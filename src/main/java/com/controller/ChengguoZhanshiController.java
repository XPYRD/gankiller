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
import com.entity.ChengguoZhanshiEntity;
import com.entity.view.ChengguoZhanshiView;
import com.service.ChengguoZhanshiService;

/**
 * 成果展示
 */
@RestController
@RequestMapping("/chengguozhanshi")
public class ChengguoZhanshiController {
    @Autowired
    private ChengguoZhanshiService chengguoZhanshiService;

    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, ChengguoZhanshiEntity chengguoZhanshi, HttpServletRequest request){
        EntityWrapper<ChengguoZhanshiEntity> ew = new EntityWrapper<ChengguoZhanshiEntity>();
        PageUtils page = chengguoZhanshiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chengguoZhanshi), params), params));
        return R.ok().put("data", page);
    }

    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, ChengguoZhanshiEntity chengguoZhanshi, HttpServletRequest request){
        EntityWrapper<ChengguoZhanshiEntity> ew = new EntityWrapper<ChengguoZhanshiEntity>();
        PageUtils page = chengguoZhanshiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chengguoZhanshi), params), params));
        return R.ok().put("data", page);
    }

    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ChengguoZhanshiEntity chengguoZhanshi = chengguoZhanshiService.selectById(id);
        return R.ok().put("data", chengguoZhanshi);
    }

    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ChengguoZhanshiEntity chengguoZhanshi = chengguoZhanshiService.selectById(id);
        return R.ok().put("data", chengguoZhanshi);
    }

    @RequestMapping("/save")
    public R save(@RequestBody ChengguoZhanshiEntity chengguoZhanshi, HttpServletRequest request){
        chengguoZhanshi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        chengguoZhanshiService.insert(chengguoZhanshi);
        return R.ok();
    }
    
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody ChengguoZhanshiEntity chengguoZhanshi, HttpServletRequest request){
        chengguoZhanshi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        chengguoZhanshiService.insert(chengguoZhanshi);
        return R.ok();
    }

    @RequestMapping("/update")
    public R update(@RequestBody ChengguoZhanshiEntity chengguoZhanshi, HttpServletRequest request){
        chengguoZhanshiService.updateById(chengguoZhanshi);
        return R.ok();
    }

    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        chengguoZhanshiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}
