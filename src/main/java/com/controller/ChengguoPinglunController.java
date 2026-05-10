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
import com.entity.ChengguoPinglunEntity;
import com.entity.view.ChengguoPinglunView;
import com.service.ChengguoPinglunService;

/**
 * 成果评论
 */
@RestController
@RequestMapping("/chengguopinglun")
public class ChengguoPinglunController {
    @Autowired
    private ChengguoPinglunService chengguoPinglunService;

    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, ChengguoPinglunEntity chengguoPinglun, HttpServletRequest request){
        EntityWrapper<ChengguoPinglunEntity> ew = new EntityWrapper<ChengguoPinglunEntity>();
        PageUtils page = chengguoPinglunService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chengguoPinglun), params), params));
        return R.ok().put("data", page);
    }

    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, ChengguoPinglunEntity chengguoPinglun, HttpServletRequest request){
        EntityWrapper<ChengguoPinglunEntity> ew = new EntityWrapper<ChengguoPinglunEntity>();
        PageUtils page = chengguoPinglunService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, chengguoPinglun), params), params));
        return R.ok().put("data", page);
    }

    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ChengguoPinglunEntity chengguoPinglun = chengguoPinglunService.selectById(id);
        return R.ok().put("data", chengguoPinglun);
    }

    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ChengguoPinglunEntity chengguoPinglun = chengguoPinglunService.selectById(id);
        return R.ok().put("data", chengguoPinglun);
    }

    @RequestMapping("/save")
    public R save(@RequestBody ChengguoPinglunEntity chengguoPinglun, HttpServletRequest request){
        chengguoPinglun.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        chengguoPinglunService.insert(chengguoPinglun);
        return R.ok();
    }
    
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody ChengguoPinglunEntity chengguoPinglun, HttpServletRequest request){
        chengguoPinglun.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        chengguoPinglunService.insert(chengguoPinglun);
        return R.ok();
    }

    @RequestMapping("/update")
    public R update(@RequestBody ChengguoPinglunEntity chengguoPinglun, HttpServletRequest request){
        chengguoPinglunService.updateById(chengguoPinglun);
        return R.ok();
    }

    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        chengguoPinglunService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}
