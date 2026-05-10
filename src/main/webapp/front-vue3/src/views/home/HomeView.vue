<template>
  <div class="home-container">
    <!-- ========== News Announcement Dialog ========== -->
    <el-dialog
      v-model="noticeVisible"
      title="系统公告"
      width="700px"
      :close-on-click-modal="false"
      class="notice-dialog"
    >
      <div v-if="notices.length > 0" class="notice-content">
        <div v-for="(item, index) in notices" :key="item.id" class="notice-item">
          <div class="notice-header">
            <span class="notice-title">{{ item.zhuanxieren }}：{{ item.tijiaobumen }}</span>
            <span class="notice-time">{{ item.tijiaoshijian }}</span>
          </div>
          <div class="notice-text">{{ item.wengaoneirong }}</div>
        </div>
      </div>
      <el-empty v-else description="暂无公告" />
      <template #footer>
        <el-button type="primary" @click="noticeVisible = false">我知道了</el-button>
      </template>
    </el-dialog>

    <!-- ========== Hero Carousel ========== -->
    <section class="hero-carousel" v-loading="loadingBanners">
      <el-carousel
        ref="carouselRef"
        height="560px"
        :interval="5000"
        :loop="true"
        arrow="never"
        @change="onSlideChange"
        class="carousel-inner"
      >
        <el-carousel-item v-for="(item, index) in bannerList" :key="item.id || index">
          <div class="slide-wrapper">
            <div
              class="slide-bg"
              :style="{ backgroundImage: `url(${resolveUploadUrl(item.value)})` }"
            />
            <div class="slide-overlay" />

            <!-- Slide Content -->
            <div class="slide-content" :class="{ active: activeSlide === index }">
              <div class="slide-tag">
                <span class="tag-line" />
                <span class="tag-text">FEATURED {{ String(index + 1).padStart(2, '0') }}</span>
              </div>
              <h1 class="slide-title">
                <span class="title-line" :style="{ '--i': 0 }">社区文化娱乐</span>
                <span class="title-line" :style="{ '--i': 1 }">管理系统</span>
              </h1>
              <p class="slide-desc">探索丰富的校园活动，参与精彩投票，展示你的成果</p>
              <div class="slide-actions">
                <button class="btn-primary" @click="$router.push('/huodongxinxi')">
                  <span>浏览活动</span>
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg>
                </button>
                <button class="btn-outline" @click="$router.push('/vote')">
                  <span>在线投票</span>
                </button>
              </div>
            </div>

            <!-- Slide Number Watermark -->
            <div class="slide-watermark" :class="{ active: activeSlide === index }">
              {{ String(index + 1).padStart(2, '0') }}
            </div>
          </div>
        </el-carousel-item>
      </el-carousel>

      <!-- Custom Controls Overlay -->
      <div class="carousel-controls">
        <!-- Slide Counter -->
        <div class="slide-counter">
          <span class="counter-current">{{ String(activeSlide + 1).padStart(2, '0') }}</span>
          <span class="counter-sep">/</span>
          <span class="counter-total">{{ String(bannerList.length).padStart(2, '0') }}</span>
        </div>

        <!-- Custom Indicators -->
        <div class="slide-indicators">
          <button
            v-for="(_, i) in bannerList"
            :key="i"
            class="indicator-btn"
            :class="{ active: activeSlide === i }"
            @click="goToSlide(i)"
          >
            <span class="indicator-track" />
            <span class="indicator-dot" />
          </button>
        </div>

        <!-- Navigation Arrows -->
        <div class="nav-arrows">
          <button class="nav-btn prev" @click="prevSlide">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="15 18 9 12 15 6"/></svg>
          </button>
          <button class="nav-btn next" @click="nextSlide">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"/></svg>
          </button>
        </div>
      </div>

      <!-- Bottom Gradient Fade -->
      <div class="carousel-bottom-fade" />
    </section>

    <!-- ========== Quick Stats Bar ========== -->
    <section class="stats-bar">
      <div class="stats-inner">
        <div class="stat-item" v-for="(stat, i) in statsList" :key="i">
          <div class="stat-icon" v-html="stat.icon" />
          <div class="stat-text">
            <span class="stat-label">{{ stat.label }}</span>
            <span class="stat-value">{{ stat.value }}</span>
          </div>
        </div>
      </div>
    </section>

    <!-- ========== Recommended Activities ========== -->
    <section class="recommend-section">
      <div class="section-header">
        <div class="header-left">
          <span class="section-eyebrow">WHAT'S ON</span>
          <h2 class="section-heading">活动信息展示</h2>
        </div>
        <div class="header-deco">
          <span class="deco-line" />
          <span class="deco-dots">· · ·</span>
        </div>
      </div>

      <div class="recommend-list" v-loading="loadingActivities">
        <el-row :gutter="24">
          <el-col :span="6" v-for="item in activityList" :key="item.id" class="list-item">
            <div
              class="activity-card"
              @click="$router.push(`/huodongxinxi/${item.id}`)"
            >
              <div class="card-image-wrap">
                <img :src="getCover(item.zhaopian)" class="card-img" loading="lazy" />
                <div class="card-image-overlay" />
              </div>
              <div class="card-body">
                <h3 class="card-title">{{ item.huodongbiaoti }}</h3>
                <div class="card-footer">
                  <span class="card-arrow">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="7" y1="17" x2="17" y2="7"/><polyline points="7 7 17 7 17 17"/></svg>
                  </span>
                </div>
              </div>
            </div>
          </el-col>
        </el-row>

        <div class="more-btn-wrapper" v-if="activityList.length > 0">
          <button class="btn-load-more" @click="$router.push('/huodongxinxi')">
            <span>查看全部活动</span>
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg>
          </button>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { get } from '../../utils/http'
import { resolveUploadUrl } from '../../utils/config'

const bannerList = ref([])
const activityList = ref([])
const notices = ref([])
const noticeVisible = ref(false)
const loadingBanners = ref(true)
const loadingActivities = ref(true)
const activeSlide = ref(0)
const carouselRef = ref(null)

const statsList = [
  {
    label: '活动信息',
    value: '持续更新',
    icon: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>'
  },
  {
    label: '在线投票',
    value: '实时参与',
    icon: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 11 12 14 22 4"/><path d="M21 12v7a2 2 0 01-2 2H5a2 2 0 01-2-2V5a2 2 0 012-2h11"/></svg>'
  },
  {
    label: '成果展示',
    value: '精彩呈现',
    icon: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>'
  },
  {
    label: '社区论坛',
    value: '自由交流',
    icon: '<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15a2 2 0 01-2 2H7l-4 4V5a2 2 0 012-2h14a2 2 0 012 2z"/></svg>'
  }
]

const fetchBanners = async () => {
  loadingBanners.value = true
  try {
    const res = await get('config/list', { page: 1, limit: 5 })
    const pageData = res?.data?.list ?? res?.list ?? res?.data?.data?.list
    if (pageData) {
      bannerList.value = pageData.filter(item => item.value)
    }
  } catch (error) {
    console.error('获取轮播图失败', error)
  } finally {
    loadingBanners.value = false
  }
}

const fetchActivities = async () => {
  loadingActivities.value = true
  try {
    const res = await get('huodongxinxi/list', { page: 1, limit: 8 })
    const pageData = res?.data?.list ?? res?.list ?? res?.data?.data?.list
    if (pageData) {
      activityList.value = pageData
    }
  } catch (error) {
    console.error('获取活动列表失败', error)
  } finally {
    loadingActivities.value = false
  }
}

const getCover = (imgs) => resolveUploadUrl(imgs)

const fetchNotices = async () => {
  try {
    const res = await get('xinwengao/list', { page: 1, limit: 5, sort: 'tijiaoshijian', order: 'desc' })
    const pageData = res?.data?.list ?? res?.list ?? res?.data?.data?.list
    if (pageData && pageData.length > 0) {
      notices.value = pageData
      noticeVisible.value = true
    }
  } catch (error) {
    console.error('获取公告失败', error)
  }
}

const onSlideChange = (index) => {
  activeSlide.value = index
}

const goToSlide = (index) => {
  carouselRef.value?.setActiveItem(index)
}

const prevSlide = () => {
  carouselRef.value?.prev()
}

const nextSlide = () => {
  carouselRef.value?.next()
}

onMounted(() => {
  fetchBanners()
  fetchActivities()
  fetchNotices()
})
</script>

<style scoped>
/* ===== Fonts ===== */
@import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&family=Noto+Sans+SC:wght@300;400;500;600;700&display=swap');

/* ===== Home Container ===== */
.home-container {
  font-family: 'Noto Sans SC', -apple-system, BlinkMacSystemFont, sans-serif;
}

/* ========================================
   HERO CAROUSEL
   Editorial / cinematic magazine style
   ======================================== */

.hero-carousel {
  position: relative;
  width: 100%;
  height: 560px;
  overflow: hidden;
}

/* Carousel base - hide Element Plus chrome */
:deep(.carousel-inner) {
  --el-carousel-arrow-display: none;
}

:deep(.el-carousel__container) {
  height: 560px;
}

:deep(.el-carousel__item) {
  overflow: hidden;
  background: #0a0a0a;
}

/* Hide Element Plus indicators */
:deep(.el-carousel__indicator),
:deep(.el-carousel__indicators),
:deep(.el-carousel__arrow) {
  display: none !important;
}

/* ===== Slide ===== */
.slide-wrapper {
  position: relative;
  width: 100%;
  height: 100%;
  overflow: hidden;
}

/* Background image with Ken Burns effect */
.slide-bg {
  position: absolute;
  inset: 0;
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
  transform: scale(1.08);
  transition: transform 6s cubic-bezier(0.25, 0.46, 0.45, 0.94);
  will-change: transform;
}

/* When the slide becomes active, slowly zoom out */
.el-carousel__item.is-active .slide-bg,
.el-carousel__item.is-instruct .slide-bg {
  transform: scale(1);
  transition: transform 6s cubic-bezier(0.25, 0.46, 0.45, 0.94);
}

/* Dark gradient overlay for readability */
.slide-overlay {
  position: absolute;
  inset: 0;
  background:
    linear-gradient(90deg,
      rgba(0,0,0,0.72) 0%,
      rgba(0,0,0,0.35) 35%,
      rgba(0,0,0,0.05) 60%,
      transparent 100%
    ),
    linear-gradient(0deg,
      rgba(0,0,0,0.45) 0%,
      transparent 30%
    );
  z-index: 1;
}

/* ===== Slide Content ===== */
.slide-content {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  z-index: 2;
  padding: 60px 80px;
  max-width: 680px;

  /* Hidden state - slides out */
  opacity: 0;
  transform: translateY(40px);
  transition: opacity 0.5s ease 0.15s, transform 0.6s cubic-bezier(0.16, 1, 0.3, 1) 0.15s;
}

.slide-content.active {
  opacity: 1;
  transform: translateY(0);
}

/* Tag line */
.slide-tag {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 20px;

  opacity: 0;
  transform: translateX(-20px);
  transition: all 0.5s ease 0.3s;
}

.slide-content.active .slide-tag {
  opacity: 1;
  transform: translateX(0);
}

.tag-line {
  display: block;
  width: 32px;
  height: 2px;
  background: var(--primary-color);
  border-radius: 1px;
}

.tag-text {
  font-family: 'Outfit', sans-serif;
  font-size: 11px;
  font-weight: 600;
  letter-spacing: 3px;
  color: var(--primary-color);
  text-transform: uppercase;
}

/* Title */
.slide-title {
  margin: 0 0 16px;
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.title-line {
  font-size: 44px;
  font-weight: 700;
  color: #fff;
  line-height: 1.15;
  letter-spacing: 1px;
  text-shadow: 0 2px 20px rgba(0,0,0,0.3);

  opacity: 0;
  transform: translateY(30px) skewY(2deg);
  transition: all 0.7s cubic-bezier(0.16, 1, 0.3, 1);
  transition-delay: calc(0.25s + var(--i) * 0.1s);
}

.slide-content.active .title-line {
  opacity: 1;
  transform: translateY(0) skewY(0);
}

/* Description */
.slide-desc {
  font-size: 16px;
  color: rgba(255,255,255,0.7);
  line-height: 1.7;
  margin-bottom: 32px;
  max-width: 480px;

  opacity: 0;
  transform: translateY(15px);
  transition: all 0.6s ease 0.5s;
}

.slide-content.active .slide-desc {
  opacity: 1;
  transform: translateY(0);
}

/* Action buttons */
.slide-actions {
  display: flex;
  gap: 14px;
  align-items: center;

  opacity: 0;
  transform: translateY(15px);
  transition: all 0.6s ease 0.6s;
}

.slide-content.active .slide-actions {
  opacity: 1;
  transform: translateY(0);
}

.btn-primary {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 14px 28px;
  background: var(--primary-color);
  color: #fff;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  font-family: inherit;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
}

.btn-primary:hover {
  background: var(--primary-light);
  transform: translateY(-2px);
  box-shadow: 0 8px 24px rgba(255, 69, 0, 0.35);
}

.btn-primary svg {
  transition: transform 0.3s ease;
}

.btn-primary:hover svg {
  transform: translateX(3px);
}

.btn-outline {
  display: inline-flex;
  align-items: center;
  padding: 14px 28px;
  background: rgba(255,255,255,0.08);
  color: #fff;
  border: 1px solid rgba(255,255,255,0.25);
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  font-family: inherit;
  cursor: pointer;
  backdrop-filter: blur(8px);
  transition: all 0.3s ease;
}

.btn-outline:hover {
  background: rgba(255,255,255,0.15);
  border-color: rgba(255,255,255,0.45);
  transform: translateY(-2px);
}

/* ===== Watermark ===== */
.slide-watermark {
  position: absolute;
  bottom: -30px;
  right: 40px;
  z-index: 2;
  font-family: 'Outfit', sans-serif;
  font-size: 200px;
  font-weight: 700;
  color: rgba(255,255,255,0.04);
  line-height: 1;
  letter-spacing: -5px;
  user-select: none;
  pointer-events: none;

  opacity: 0;
  transform: translateY(40px) scale(1.1);
  transition: all 0.8s cubic-bezier(0.16, 1, 0.3, 1) 0.2s;
}

.slide-watermark.active {
  opacity: 1;
  transform: translateY(0) scale(1);
}

/* ===== Carousel Custom Controls ===== */
.carousel-controls {
  position: absolute;
  bottom: 36px;
  right: 50px;
  z-index: 10;
  display: flex;
  align-items: center;
  gap: 28px;
}

/* Slide Counter */
.slide-counter {
  font-family: 'Outfit', sans-serif;
  display: flex;
  align-items: baseline;
  gap: 4px;
  color: #fff;
}

.counter-current {
  font-size: 32px;
  font-weight: 700;
  line-height: 1;
}

.counter-sep {
  font-size: 14px;
  color: rgba(255,255,255,0.4);
  margin: 0 2px;
}

.counter-total {
  font-size: 14px;
  font-weight: 400;
  color: rgba(255,255,255,0.5);
}

/* Indicators */
.slide-indicators {
  display: flex;
  gap: 8px;
  align-items: center;
}

.indicator-btn {
  position: relative;
  width: 40px;
  height: 4px;
  background: rgba(255,255,255,0.2);
  border: none;
  border-radius: 2px;
  cursor: pointer;
  overflow: hidden;
  padding: 0;
  transition: background 0.3s ease;
}

.indicator-btn:hover {
  background: rgba(255,255,255,0.35);
}

.indicator-dot {
  display: none;
}

.indicator-track {
  position: absolute;
  top: 0;
  left: 0;
  height: 100%;
  width: 0;
  background: var(--primary-color);
  border-radius: 2px;
  transition: none;
}

.indicator-btn.active {
  background: rgba(255,255,255,0.15);
}

.indicator-btn.active .indicator-track {
  width: 100%;
  transition: width 5s linear;
}

/* Navigation Arrows */
.nav-arrows {
  display: flex;
  gap: 6px;
}

.nav-btn {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(255,255,255,0.08);
  border: 1px solid rgba(255,255,255,0.15);
  border-radius: 50%;
  color: #fff;
  cursor: pointer;
  backdrop-filter: blur(6px);
  transition: all 0.3s ease;
}

.nav-btn:hover {
  background: var(--primary-color);
  border-color: var(--primary-color);
  transform: scale(1.08);
  box-shadow: 0 4px 16px rgba(255, 69, 0, 0.3);
}

/* Bottom fade */
.carousel-bottom-fade {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 80px;
  background: linear-gradient(0deg, var(--bg-page) 0%, transparent 100%);
  z-index: 3;
  pointer-events: none;
}

/* ========================================
   STATS BAR
   ======================================== */

.stats-bar {
  background: #fff;
  border-bottom: 1px solid var(--border-color);
  box-shadow: var(--shadow-sm);
  position: relative;
  z-index: 5;
}

.stats-inner {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  display: flex;
  justify-content: space-around;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 20px 0;
  flex: 1;
  justify-content: center;
  position: relative;
}

.stat-item:not(:last-child)::after {
  content: '';
  position: absolute;
  right: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 1px;
  height: 28px;
  background: var(--border-color);
}

.stat-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 44px;
  height: 44px;
  border-radius: 10px;
  background: var(--primary-bg);
  color: var(--primary-color);
  flex-shrink: 0;
}

.stat-text {
  display: flex;
  flex-direction: column;
}

.stat-label {
  font-size: 12px;
  color: var(--text-muted);
  letter-spacing: 0.5px;
}

.stat-value {
  font-family: 'Outfit', sans-serif;
  font-size: 15px;
  font-weight: 600;
  color: var(--text-primary);
}

/* ========================================
   RECOMMEND SECTION
   ======================================== */

.recommend-section {
  max-width: 1200px;
  margin: 0 auto;
  padding: 50px 20px 60px;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  margin-bottom: 36px;
  padding-bottom: 18px;
  border-bottom: 1px solid var(--border-color);
}

.header-left {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.section-eyebrow {
  font-family: 'Outfit', sans-serif;
  font-size: 11px;
  font-weight: 600;
  letter-spacing: 3px;
  color: var(--primary-color);
}

.section-heading {
  font-size: 28px;
  font-weight: 700;
  color: var(--text-primary);
  margin: 0;
}

.header-deco {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  gap: 6px;
}

.deco-line {
  width: 48px;
  height: 2px;
  background: var(--primary-color);
  border-radius: 1px;
}

.deco-dots {
  font-family: 'Outfit', sans-serif;
  font-size: 12px;
  letter-spacing: 4px;
  color: var(--text-muted);
}

/* Activity Cards */
.list-item {
  margin-bottom: 24px;
}

.activity-card {
  position: relative;
  border-radius: 14px;
  overflow: hidden;
  cursor: pointer;
  background: #fff;
  transition: transform 0.4s cubic-bezier(0.16, 1, 0.3, 1), box-shadow 0.4s ease;
  box-shadow: 0 2px 8px rgba(0,0,0,0.06);
}

.activity-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 32px rgba(0,0,0,0.12);
}

.card-image-wrap {
  position: relative;
  height: 220px;
  overflow: hidden;
}

.card-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1);
}

.activity-card:hover .card-img {
  transform: scale(1.06);
}

.card-image-overlay {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 60%;
  background: linear-gradient(0deg, rgba(0,0,0,0.15) 0%, transparent 100%);
  pointer-events: none;
}

.card-body {
  padding: 18px 20px;
}

.card-title {
  font-size: 15px;
  font-weight: 600;
  color: var(--text-primary);
  margin: 0;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  transition: color 0.3s ease;
}

.activity-card:hover .card-title {
  color: var(--primary-color);
}

.card-footer {
  display: flex;
  justify-content: flex-end;
  margin-top: 10px;
}

.card-arrow {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 30px;
  height: 30px;
  border-radius: 50%;
  background: var(--primary-bg);
  color: var(--primary-color);
  transition: all 0.3s ease;
}

.activity-card:hover .card-arrow {
  background: var(--primary-color);
  color: #fff;
  transform: rotate(0deg);
}

/* Load More */
.more-btn-wrapper {
  text-align: center;
  margin-top: 32px;
}

.btn-load-more {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 14px 36px;
  background: transparent;
  color: var(--text-primary);
  border: 2px solid var(--border-color);
  border-radius: 10px;
  font-size: 14px;
  font-weight: 600;
  font-family: inherit;
  cursor: pointer;
  transition: all 0.3s ease;
}

.btn-load-more:hover {
  border-color: var(--primary-color);
  color: var(--primary-color);
  background: var(--primary-bg);
}

.btn-load-more svg {
  transition: transform 0.3s ease;
}

.btn-load-more:hover svg {
  transform: translateX(4px);
}

/* ===== Responsive ===== */
@media (max-width: 768px) {
  .hero-carousel,
  :deep(.el-carousel__container) {
    height: 380px;
  }

  .slide-content {
    padding: 30px 24px;
    max-width: 100%;
  }

  .title-line {
    font-size: 28px;
  }

  .slide-desc {
    font-size: 14px;
    margin-bottom: 20px;
  }

  .slide-watermark {
    font-size: 120px;
    right: 16px;
    bottom: -10px;
  }

  .carousel-controls {
    right: 20px;
    bottom: 24px;
    gap: 16px;
  }

  .counter-current {
    font-size: 24px;
  }

  .slide-actions {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }

  .btn-primary, .btn-outline {
    padding: 12px 22px;
    font-size: 13px;
  }

  .stats-inner {
    flex-wrap: wrap;
    gap: 0;
  }

  .stat-item {
    flex: 0 0 50%;
    padding: 16px 0;
  }

  .stat-item:nth-child(2)::after {
    display: none;
  }

  .section-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 12px;
  }

  .header-deco {
    display: none;
  }

  .section-heading {
    font-size: 22px;
  }
}

/* ========== Notice Dialog ========== */
:deep(.notice-dialog .el-dialog__body) {
  max-height: 500px;
  overflow-y: auto;
  padding: 20px 24px;
}

.notice-item {
  margin-bottom: 24px;
  padding-bottom: 20px;
  border-bottom: 1px solid var(--border-color);
}

.notice-item:last-child {
  margin-bottom: 0;
  padding-bottom: 0;
  border-bottom: none;
}

.notice-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.notice-title {
  font-size: 15px;
  font-weight: 600;
  color: var(--text-primary);
}

.notice-time {
  font-size: 13px;
  color: var(--text-muted);
  white-space: nowrap;
}

.notice-text {
  font-size: 14px;
  line-height: 1.8;
  color: var(--text-secondary);
  text-indent: 2em;
}
</style>
