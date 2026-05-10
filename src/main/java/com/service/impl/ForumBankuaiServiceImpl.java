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
import com.dao.ForumBankuaiDao;
import com.entity.ForumBankuaiEntity;
import com.service.ForumBankuaiService;
import com.entity.view.ForumBankuaiView;

@Service("forumBankuaiService")
public class ForumBankuaiServiceImpl extends ServiceImpl<ForumBankuaiDao, ForumBankuaiEntity> implements ForumBankuaiService {
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ForumBankuaiEntity> page = this.selectPage(
                new Query<ForumBankuaiEntity>(params).getPage(),
                new EntityWrapper<ForumBankuaiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ForumBankuaiEntity> wrapper) {
		  Page<ForumBankuaiView> page =new Query<ForumBankuaiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<ForumBankuaiView> selectListView(Wrapper<ForumBankuaiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ForumBankuaiView selectView(Wrapper<ForumBankuaiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}
