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
import com.entity.ToupiaoJiluEntity;
import com.entity.view.ToupiaoJiluView;
import com.service.ToupiaoJiluService;

/**
 * 投票记录
 */
@RestController
@RequestMapping("/toupiaojilu")
public class ToupiaoJiluController {
    @Autowired
    private ToupiaoJiluService toupiaoJiluService;

    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, ToupiaoJiluEntity toupiaoJilu, HttpServletRequest request){
        EntityWrapper<ToupiaoJiluEntity> ew = new EntityWrapper<ToupiaoJiluEntity>();
        PageUtils page = toupiaoJiluService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, toupiaoJilu), params), params));
        return R.ok().put("data", page);
    }

    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, ToupiaoJiluEntity toupiaoJilu, HttpServletRequest request){
        EntityWrapper<ToupiaoJiluEntity> ew = new EntityWrapper<ToupiaoJiluEntity>();
        PageUtils page = toupiaoJiluService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, toupiaoJilu), params), params));
        return R.ok().put("data", page);
    }

    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ToupiaoJiluEntity toupiaoJilu = toupiaoJiluService.selectById(id);
        return R.ok().put("data", toupiaoJilu);
    }

    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ToupiaoJiluEntity toupiaoJilu = toupiaoJiluService.selectById(id);
        return R.ok().put("data", toupiaoJilu);
    }

    @RequestMapping("/save")
    public R save(@RequestBody ToupiaoJiluEntity toupiaoJilu, HttpServletRequest request){
        toupiaoJilu.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        toupiaoJiluService.insert(toupiaoJilu);
        return R.ok();
    }
    
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody ToupiaoJiluEntity toupiaoJilu, HttpServletRequest request){
        toupiaoJilu.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
        toupiaoJiluService.insert(toupiaoJilu);
        return R.ok();
    }

    @RequestMapping("/update")
    public R update(@RequestBody ToupiaoJiluEntity toupiaoJilu, HttpServletRequest request){
        toupiaoJiluService.updateById(toupiaoJilu);
        return R.ok();
    }

    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        toupiaoJiluService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}
