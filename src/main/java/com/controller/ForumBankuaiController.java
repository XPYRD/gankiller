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
import com.entity.ForumBankuaiEntity;
import com.entity.view.ForumBankuaiView;
import com.service.ForumBankuaiService;

/**
 * 论坛板块
 */
@RestController
@RequestMapping("/forumbankuai")
public class ForumBankuaiController {
    @Autowired
    private ForumBankuaiService forumBankuaiService;

    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, ForumBankuaiEntity forumBankuai, HttpServletRequest request){
        EntityWrapper<ForumBankuaiEntity> ew = new EntityWrapper<ForumBankuaiEntity>();
        PageUtils page = forumBankuaiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, forumBankuai), params), params));
        return R.ok().put("data", page);
    }

    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, ForumBankuaiEntity forumBankuai, HttpServletRequest request){
        EntityWrapper<ForumBankuaiEntity> ew = new EntityWrapper<ForumBankuaiEntity>();
        PageUtils page = forumBankuaiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, forumBankuai), params), params));
        return R.ok().put("data", page);
    }

    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ForumBankuaiEntity forumBankuai = forumBankuaiService.selectById(id);
        return R.ok().put("data", forumBankuai);
    }

    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ForumBankuaiEntity forumBankuai = forumBankuaiService.selectById(id);
        return R.ok().put("data", forumBankuai);
    }

    @RequestMapping("/save")
    public R save(@RequestBody ForumBankuaiEntity forumBankuai, HttpServletRequest request){
        forumBankuai.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        forumBankuaiService.insert(forumBankuai);
        return R.ok();
    }
    
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody ForumBankuaiEntity forumBankuai, HttpServletRequest request){
        forumBankuai.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        forumBankuaiService.insert(forumBankuai);
        return R.ok();
    }

    @RequestMapping("/update")
    public R update(@RequestBody ForumBankuaiEntity forumBankuai, HttpServletRequest request){
        forumBankuaiService.updateById(forumBankuai);
        return R.ok();
    }

    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        forumBankuaiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}
