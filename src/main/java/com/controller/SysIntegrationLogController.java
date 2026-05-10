package com.controller;

import java.util.Arrays;
import java.util.Date;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.entity.SysIntegrationLogEntity;
import com.entity.view.SysIntegrationLogView;
import com.service.SysIntegrationLogService;

/**
 * 系统集成日志
 */
@RestController
@RequestMapping("/sysintegrationlog")
public class SysIntegrationLogController {
    @Autowired
    private SysIntegrationLogService sysIntegrationLogService;

    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, SysIntegrationLogEntity sysIntegrationLog, HttpServletRequest request){
        EntityWrapper<SysIntegrationLogEntity> ew = new EntityWrapper<SysIntegrationLogEntity>();
        PageUtils page = sysIntegrationLogService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, sysIntegrationLog), params), params));
        return R.ok().put("data", page);
    }

    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, SysIntegrationLogEntity sysIntegrationLog, HttpServletRequest request){
        EntityWrapper<SysIntegrationLogEntity> ew = new EntityWrapper<SysIntegrationLogEntity>();
        PageUtils page = sysIntegrationLogService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, sysIntegrationLog), params), params));
        return R.ok().put("data", page);
    }

    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        SysIntegrationLogEntity sysIntegrationLog = sysIntegrationLogService.selectById(id);
        return R.ok().put("data", sysIntegrationLog);
    }

    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        SysIntegrationLogEntity sysIntegrationLog = sysIntegrationLogService.selectById(id);
        return R.ok().put("data", sysIntegrationLog);
    }

    @RequestMapping("/save")
    public R save(@RequestBody SysIntegrationLogEntity sysIntegrationLog, HttpServletRequest request){
        sysIntegrationLog.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        sysIntegrationLogService.insert(sysIntegrationLog);
        return R.ok();
    }
    
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody SysIntegrationLogEntity sysIntegrationLog, HttpServletRequest request){
        sysIntegrationLog.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        sysIntegrationLogService.insert(sysIntegrationLog);
        return R.ok();
    }

    @RequestMapping("/update")
    public R update(@RequestBody SysIntegrationLogEntity sysIntegrationLog, HttpServletRequest request){
        sysIntegrationLogService.updateById(sysIntegrationLog);
        return R.ok();
    }

    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        sysIntegrationLogService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}
