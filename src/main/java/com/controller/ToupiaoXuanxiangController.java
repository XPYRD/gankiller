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
import com.entity.ToupiaoXuanxiangEntity;
import com.entity.view.ToupiaoXuanxiangView;
import com.service.ToupiaoXuanxiangService;

/**
 * 投票选项
 */
@RestController
@RequestMapping("/toupiaoxuanxiang")
public class ToupiaoXuanxiangController {
    @Autowired
    private ToupiaoXuanxiangService toupiaoXuanxiangService;

    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, ToupiaoXuanxiangEntity toupiaoXuanxiang, HttpServletRequest request){
        EntityWrapper<ToupiaoXuanxiangEntity> ew = new EntityWrapper<ToupiaoXuanxiangEntity>();
        PageUtils page = toupiaoXuanxiangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, toupiaoXuanxiang), params), params));
        return R.ok().put("data", page);
    }

    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, ToupiaoXuanxiangEntity toupiaoXuanxiang, HttpServletRequest request){
        EntityWrapper<ToupiaoXuanxiangEntity> ew = new EntityWrapper<ToupiaoXuanxiangEntity>();
        PageUtils page = toupiaoXuanxiangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, toupiaoXuanxiang), params), params));
        return R.ok().put("data", page);
    }

    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ToupiaoXuanxiangEntity toupiaoXuanxiang = toupiaoXuanxiangService.selectById(id);
        return R.ok().put("data", toupiaoXuanxiang);
    }

    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ToupiaoXuanxiangEntity toupiaoXuanxiang = toupiaoXuanxiangService.selectById(id);
        return R.ok().put("data", toupiaoXuanxiang);
    }

    @RequestMapping("/save")
    public R save(@RequestBody ToupiaoXuanxiangEntity toupiaoXuanxiang, HttpServletRequest request){
        toupiaoXuanxiang.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        toupiaoXuanxiangService.insert(toupiaoXuanxiang);
        return R.ok();
    }
    
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody ToupiaoXuanxiangEntity toupiaoXuanxiang, HttpServletRequest request){
        toupiaoXuanxiang.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        toupiaoXuanxiangService.insert(toupiaoXuanxiang);
        return R.ok();
    }

    @RequestMapping("/update")
    public R update(@RequestBody ToupiaoXuanxiangEntity toupiaoXuanxiang, HttpServletRequest request){
        toupiaoXuanxiangService.updateById(toupiaoXuanxiang);
        return R.ok();
    }

    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        toupiaoXuanxiangService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}
