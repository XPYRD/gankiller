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
import com.entity.ToupiaoHuodongEntity;
import com.entity.view.ToupiaoHuodongView;
import com.service.ToupiaoHuodongService;

/**
 * 投票活动
 */
@RestController
@RequestMapping("/toupiaohuodong")
public class ToupiaoHuodongController {
    @Autowired
    private ToupiaoHuodongService toupiaoHuodongService;

    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, ToupiaoHuodongEntity toupiaoHuodong, HttpServletRequest request){
        EntityWrapper<ToupiaoHuodongEntity> ew = new EntityWrapper<ToupiaoHuodongEntity>();
        PageUtils page = toupiaoHuodongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, toupiaoHuodong), params), params));
        return R.ok().put("data", page);
    }

    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, ToupiaoHuodongEntity toupiaoHuodong, HttpServletRequest request){
        EntityWrapper<ToupiaoHuodongEntity> ew = new EntityWrapper<ToupiaoHuodongEntity>();
        PageUtils page = toupiaoHuodongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, toupiaoHuodong), params), params));
        return R.ok().put("data", page);
    }

    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ToupiaoHuodongEntity toupiaoHuodong = toupiaoHuodongService.selectById(id);
        return R.ok().put("data", toupiaoHuodong);
    }

    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ToupiaoHuodongEntity toupiaoHuodong = toupiaoHuodongService.selectById(id);
        return R.ok().put("data", toupiaoHuodong);
    }

    @RequestMapping("/save")
    public R save(@RequestBody ToupiaoHuodongEntity toupiaoHuodong, HttpServletRequest request){
        toupiaoHuodong.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        toupiaoHuodongService.insert(toupiaoHuodong);
        return R.ok();
    }
    
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody ToupiaoHuodongEntity toupiaoHuodong, HttpServletRequest request){
        toupiaoHuodong.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        toupiaoHuodongService.insert(toupiaoHuodong);
        return R.ok();
    }

    @RequestMapping("/update")
    public R update(@RequestBody ToupiaoHuodongEntity toupiaoHuodong, HttpServletRequest request){
        toupiaoHuodongService.updateById(toupiaoHuodong);
        return R.ok();
    }

    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        toupiaoHuodongService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}
