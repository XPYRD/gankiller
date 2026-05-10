package com.controller;

import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.utils.R;
import com.entity.XueshengEntity;
import com.service.XueshengService;
import com.entity.SysIntegrationLogEntity;
import com.service.SysIntegrationLogService;

/**
 * 安防系统集成联调接口
 */
@RestController
@RequestMapping("/api/integration/security")
public class IntegrationSecurityController {

    @Autowired
    private XueshengService xueshengService;
    
    @Autowired
    private SysIntegrationLogService sysIntegrationLogService;

    /**
     * 人脸核验：安防系统扫描人脸后，调用此接口查询系统内的报名等相关业务信息
     */
    @IgnoreAuth
    @RequestMapping("/verifyFaceId")
    public R verifyFaceId(@RequestBody Map<String, String> payload) {
        String faceId = payload.get("faceId");
        
        if (StringUtils.isBlank(faceId)) {
            return R.error("缺少 faceId 特征标识");
        }

        try {
            EntityWrapper<XueshengEntity> ew = new EntityWrapper<>();
            ew.eq("face_id", faceId);
            XueshengEntity user = xueshengService.selectOne(ew);
            
            if (user != null) {
                logSuccess("安防核验/识别", payload.toString());
                return R.ok("识别通过").put("userInfo", user);
            } else {
                logError("安防核验/识别", payload.toString(), "未绑定的人脸标识");
                return R.error("人脸比对失败，查无此人");
            }
        } catch (Exception e) {
            logError("安防核验/识别", payload.toString(), e.getMessage());
            return R.error("调用内部处理抛出异常");
        }
    }
    
    /**
     * 人员流量数据回流：安防系统的路况摄像头同步客流情况
     */
    @IgnoreAuth
    @RequestMapping("/reportFlow")
    public R reportFlow(@RequestBody Map<String, Object> payload) {
        // 由于安全考量，我们记录入库以备查询
        logSuccess("客流数据同步", payload.toString());
        return R.ok("文化大屏端已成功接收流量数据汇总");
    }

    private void logError(String path, String payload, String errorMsg) {
        SysIntegrationLogEntity log = new SysIntegrationLogEntity();
        log.setSystemName("SecuritySystem-安防");
        log.setApiPath(path);
        log.setRequestPayload(payload);
        log.setResponseStatus("ERROR");
        log.setErrorMessage(errorMsg);
        sysIntegrationLogService.insert(log);
    }
    
    private void logSuccess(String path, String payload) {
        SysIntegrationLogEntity log = new SysIntegrationLogEntity();
        log.setSystemName("SecuritySystem-安防");
        log.setApiPath(path);
        log.setRequestPayload(payload);
        log.setResponseStatus("SUCCESS");
        sysIntegrationLogService.insert(log);
    }
}
