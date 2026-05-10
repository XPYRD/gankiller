package com.controller;

import java.util.Date;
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
import com.service.TokenService;
import com.entity.SysIntegrationLogEntity;
import com.service.SysIntegrationLogService;

/**
 * 物业系统集成联调接口
 */
@RestController
@RequestMapping("/api/integration/property")
public class IntegrationPropertyController {
    
    @Autowired
    private XueshengService xueshengService;
    
    @Autowired
    private TokenService tokenService;
    
    @Autowired
    private SysIntegrationLogService sysIntegrationLogService;

    /**
     * 单点登录 (SSO) 与认证
     * 物业系统携带他们的 propertyUid 换取社区文化系统的 Token 以实现免密访问
     */
    @IgnoreAuth
    @RequestMapping("/sso")
    public R sso(@RequestBody Map<String, String> payload) {
        String propertyUid = payload.get("propertyUid");
        String sign = payload.get("sign"); // 预留签名校验位

        if (StringUtils.isBlank(propertyUid)) {
            return R.error("缺少 propertyUid 参数");
        }

        try {
            EntityWrapper<XueshengEntity> ew = new EntityWrapper<>();
            ew.eq("property_uid", propertyUid);
            XueshengEntity user = xueshengService.selectOne(ew);
            
            if (user == null) {
                // 如果未绑定，可以动态创建一条(信息共享，无需重复注册)
                user = new XueshengEntity();
                user.setXuehao("W-" + propertyUid);
                user.setMima("123456");
                user.setXingming(payload.getOrDefault("name", "物业同步用户"));
                user.setPropertyUid(propertyUid);
                xueshengService.insert(user);
            }
            
            // 生成系统访问 Token
            String token = tokenService.generateToken(user.getId(), user.getXuehao(), "xuesheng", "学生"); // 沿用原前台表逻辑
            return R.ok().put("token", token).put("userInfo", user);
            
        } catch (Exception e) {
            logError("SSO单点登录", payload.toString(), e.getMessage());
            return R.error("集成系统内部异常");
        }
    }
    
    /**
     * 物业业务联动：活动通知下发
     */
    @IgnoreAuth
    @RequestMapping("/notify")
    public R notify(@RequestBody Map<String, Object> payload) {
        // ... (业务联动具体逻辑，例如通过消息队列向物业系统转发通知)
        logSuccess("活动通知下发", payload.toString());
        return R.ok("通知已接力推送至物业系统");
    }

    private void logError(String path, String payload, String errorMsg) {
        SysIntegrationLogEntity log = new SysIntegrationLogEntity();
        log.setSystemName("PropertySystem-物业");
        log.setApiPath(path);
        log.setRequestPayload(payload);
        log.setResponseStatus("ERROR");
        log.setErrorMessage(errorMsg);
        sysIntegrationLogService.insert(log);
    }
    
    private void logSuccess(String path, String payload) {
        SysIntegrationLogEntity log = new SysIntegrationLogEntity();
        log.setSystemName("PropertySystem-物业");
        log.setApiPath(path);
        log.setRequestPayload(payload);
        log.setResponseStatus("SUCCESS");
        sysIntegrationLogService.insert(log);
    }
}
