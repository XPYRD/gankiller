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
import com.dao.ForumTieziDao;
import com.entity.ForumTieziEntity;
import com.service.ForumTieziService;
import com.entity.view.ForumTieziView;

@Service("forumTieziService")
public class ForumTieziServiceImpl extends ServiceImpl<ForumTieziDao, ForumTieziEntity> implements ForumTieziService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ForumTieziEntity> page = this.selectPage(
                new Query<ForumTieziEntity>(params).getPage(),
                new EntityWrapper<ForumTieziEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ForumTieziEntity> wrapper) {
		  Page<ForumTieziView> page =new Query<ForumTieziView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ForumTieziView> selectListView(Wrapper<ForumTieziEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ForumTieziView selectView(Wrapper<ForumTieziEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
