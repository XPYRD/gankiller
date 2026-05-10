package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.ForumBankuaiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.entity.view.ForumBankuaiView;

/**
 * 论坛板块
 */
public interface ForumBankuaiService extends IService<ForumBankuaiEntity> {
    PageUtils queryPage(Map<String, Object> params);
    List<ForumBankuaiView> selectListView(Wrapper<ForumBankuaiEntity> wrapper);
    PageUtils queryPage(Map<String, Object> params,Wrapper<ForumBankuaiEntity> wrapper);
   	ForumBankuaiView selectView(@Param("ew") Wrapper<ForumBankuaiEntity> wrapper);
}
