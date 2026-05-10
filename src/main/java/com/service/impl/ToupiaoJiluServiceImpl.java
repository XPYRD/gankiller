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
import com.dao.ToupiaoJiluDao;
import com.entity.ToupiaoJiluEntity;
import com.service.ToupiaoJiluService;
import com.entity.view.ToupiaoJiluView;

@Service("toupiaoJiluService")
public class ToupiaoJiluServiceImpl extends ServiceImpl<ToupiaoJiluDao, ToupiaoJiluEntity> implements ToupiaoJiluService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ToupiaoJiluEntity> page = this.selectPage(
                new Query<ToupiaoJiluEntity>(params).getPage(),
                new EntityWrapper<ToupiaoJiluEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ToupiaoJiluEntity> wrapper) {
		  Page<ToupiaoJiluView> page =new Query<ToupiaoJiluView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ToupiaoJiluView> selectListView(Wrapper<ToupiaoJiluEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ToupiaoJiluView selectView(Wrapper<ToupiaoJiluEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
