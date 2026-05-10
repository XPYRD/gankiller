package com.controller;

import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.Date;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.io.FileUtils;
import org.apache.commons.io.IOUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.ConfigEntity;
import com.entity.EIException;
import com.service.ConfigService;
import com.utils.R;

/**
 * 上传文件映射表
 */
@RestController
@RequestMapping("file")
@SuppressWarnings({"unchecked","rawtypes"})
public class FileController{
	// 允许上传的文件扩展名白名单
	private static final List<String> ALLOWED_EXTENSIONS = Arrays.asList(
		"jpg", "jpeg", "png", "gif", "bmp", "webp", "svg",
		"pdf", "doc", "docx", "xls", "xlsx", "ppt", "pptx",
		"txt", "zip", "rar", "mp4", "avi", "mp3", "wav"
	);
	// 禁止上传的危险扩展名
	private static final List<String> DANGEROUS_EXTENSIONS = Arrays.asList(
		"jsp", "jspx", "jsw", "jsv", "jspf", "exe", "bat", "cmd", "sh", "php", "asp", "aspx"
	);

	@Autowired
    private ConfigService configService;
	/**
	 * 上传文件
	 */
	@RequestMapping("/upload")
	public R upload(@RequestParam("file") MultipartFile file, String type,HttpServletRequest request) throws Exception {
		if (file.isEmpty()) {
			throw new EIException("上传文件不能为空");
		}
		String originalFilename = file.getOriginalFilename();
		String fileExt = originalFilename.substring(originalFilename.lastIndexOf(".") + 1).toLowerCase();
		// 检查危险扩展名
		if (DANGEROUS_EXTENSIONS.contains(fileExt)) {
			throw new EIException("不允许上传该类型的文件");
		}
		// 检查白名单
		if (!ALLOWED_EXTENSIONS.contains(fileExt)) {
			throw new EIException("仅支持上传图片或常见文档类型: " + String.join(", ", ALLOWED_EXTENSIONS));
		}
		String fileName = new Date().getTime() + "." + fileExt;
		File dest = new File(request.getSession().getServletContext().getRealPath("/upload") + "/" + fileName);
		file.transferTo(dest);
		/**
 		 * 如果使用idea或者eclipse重启项目，发现之前上传的图片或者文件丢失，将下面一行代码注释打开
  		 * 请将以下的"D:\\ssmpiv99\\src\\main\\webapp\\upload"替换成你本地项目的upload路径，
 		 * 并且项目路径不能存在中文、空格等特殊字符
 		 */
//		FileUtils.copyFile(dest, new File("D:\\ssmpiv99\\src\\main\\webapp\\upload"+"/"+fileName)); /**修改了路径以后请将该行最前面的//注释去掉**/
		if(StringUtils.isNotBlank(type) && type.equals("1")) {
			ConfigEntity configEntity = configService.selectOne(new EntityWrapper<ConfigEntity>().eq("name", "faceFile"));
			if(configEntity==null) {
				configEntity = new ConfigEntity();
				configEntity.setName("faceFile");
				configEntity.setValue(fileName);
			} else {
				configEntity.setValue(fileName);
			}
			configService.insertOrUpdate(configEntity);
		}
		return R.ok().put("file", fileName);
	}

	/**
	 * 下载文件
	 */
	@IgnoreAuth
	@RequestMapping("/download")
	public void download(@RequestParam String fileName, HttpServletRequest request, HttpServletResponse response) {
		try {
			// 路径遍历保护：仅提取文件名，去除任何目录前缀
			String safeFileName = new File(fileName).getName();
			File file = new File(request.getSession().getServletContext().getRealPath("/upload") + "/" + safeFileName);
			// 额外检查：确保文件确实在 upload 目录内
			String uploadDir = request.getSession().getServletContext().getRealPath("/upload");
			if (!file.getCanonicalPath().startsWith(new File(uploadDir).getCanonicalPath())) {
				response.sendError(HttpServletResponse.SC_FORBIDDEN, "非法的文件路径");
				return;
			}
			if (file.exists()) {
				response.reset();
				response.setHeader("Content-Disposition", "attachment; filename=\"" + safeFileName + "\"");
				response.setHeader("Cache-Control", "no-cache");
				response.setHeader("Access-Control-Allow-Credentials", "true");
				response.setContentType("application/octet-stream; charset=UTF-8");
				IOUtils.write(FileUtils.readFileToByteArray(file), response.getOutputStream());
			}

		} catch (IOException e) {
			e.printStackTrace();
		}
	}

}
