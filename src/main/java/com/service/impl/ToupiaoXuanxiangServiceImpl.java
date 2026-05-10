package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;
import com.dao.ToupiaoXuanxiangDao;
import com.entity.ToupiaoXuanxiangEntity;
import com.service.ToupiaoXuanxiangService;
import com.entity.view.ToupiaoXuanxiangView;

@Service("toupiaoXuanxiangService")
public class ToupiaoXuanxiangServiceImpl extends ServiceImpl<ToupiaoXuanxiangDao, ToupiaoXuanxiangEntity> implements ToupiaoXuanxiangService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ToupiaoXuanxiangEntity> page = this.selectPage(
                new Query<ToupiaoXuanxiangEntity>(params).getPage(),
                new EntityWrapper<ToupiaoXuanxiangEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ToupiaoXuanxiangEntity> wrapper) {
		  Page<ToupiaoXuanxiangView> page =new Query<ToupiaoXuanxiangView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ToupiaoXuanxiangView> selectListView(Wrapper<ToupiaoXuanxiangEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ToupiaoXuanxiangView selectView(Wrapper<ToupiaoXuanxiangEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
