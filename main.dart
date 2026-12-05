<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Setabae</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@400;600;700;800;900&family=Tajawal:wght@400;500;700;800;900&display=swap" rel="stylesheet" />
  <style>
    * {
      box-sizing: border-box;
      -webkit-tap-highlight-color: transparent;
    }

    html, body {
      margin: 0;
      padding: 0;
      width: 100%;
      height: 100%;
      background-color: #000000;
      color: #ffffff;
      font-family: 'Cairo', 'Tajawal', sans-serif;
      overflow: hidden;
      user-select: none;
    }

    .app-viewport-shell {
      width: 100%;
      height: 100%;
      display: flex;
      align-items: center;
      justify-content: center;
      background-color: #000000;
    }

    .phone-frame {
      width: 100%;
      height: 100%;
      background-color: #000000;
      position: relative;
      display: flex;
      flex-direction: column;
      overflow: hidden;
    }

    @media (min-width: 640px) {
      .app-viewport-shell {
        padding: 16px;
        background-color: #09090b;
      }

      .phone-frame {
        width: 390px;
        height: 844px;
        max-height: calc(100vh - 32px);
        border-radius: 42px;
        border: 7px solid #262626;
        box-shadow: 0 28px 90px rgba(0, 0, 0, 0.92);
      }
    }

    .no-scrollbar::-webkit-scrollbar {
      display: none;
    }
    .no-scrollbar {
      -ms-overflow-style: none;
      scrollbar-width: none;
    }

    .vertical-feed {
      height: 100%;
      width: 100%;
      overflow-y: auto;
      scroll-snap-type: y mandatory;
      scroll-behavior: smooth;
    }

    .video-slide {
      height: 100%;
      width: 100%;
      scroll-snap-align: start;
      scroll-snap-stop: always;
      position: relative;
      flex-shrink: 0;
      background-color: #000000;
      overflow: hidden;
    }

    @keyframes spinDisc {
      from { transform: rotate(0deg); }
      to { transform: rotate(360deg); }
    }
    .spin-disc {
      animation: spinDisc 5.5s linear infinite;
    }

    @keyframes pulseLike {
      0% { transform: scale(1); }
      45% { transform: scale(1.32); }
      100% { transform: scale(1); }
    }
    .pulse-like {
      animation: pulseLike 0.25s ease-out;
    }

    @keyframes slideUpSheet {
      from { transform: translateY(100%); }
      to { transform: translateY(0); }
    }
    .slide-up-sheet {
      animation: slideUpSheet 0.24s cubic-bezier(0.16, 1, 0.3, 1);
    }
  </style>
</head>
<body>
  <div class="app-viewport-shell">
    <div id="phone-frame" class="phone-frame">

      <!-- شريط الحالة العلوي -->
      <header class="h-9 px-4 bg-black/95 border-b border-white/10 flex items-center justify-between text-[11px] font-bold text-neutral-300 shrink-0 z-30">
        <span>9:41</span>
        <span class="font-extrabold tracking-wide text-white">Setabae</span>
        <span id="header-active-handle" class="text-[10px] text-[#25F4EE] truncate max-w-[110px]" dir="ltr"></span>
      </header>

      <!-- إشعار منبثق داخل التطبيق -->
      <div id="setabae-toast" class="hidden absolute top-12 left-3 right-3 z-50 bg-[#121212]/95 border border-white/15 text-white text-xs font-bold px-3.5 py-2.5 rounded-2xl shadow-2xl flex items-center justify-between gap-2">
        <span id="setabae-toast-msg" class="truncate"></span>
        <button type="button" onclick="hideToast()" class="text-neutral-400 hover:text-white text-[11px] shrink-0">إغلاق</button>
      </div>

      <!-- منطقة الشاشات الرئيسية -->
      <main class="flex-1 relative overflow-hidden bg-black">

        <!-- 1. شاشة الفيديو العمودية (لك / متابعة) -->
        <section id="screen-feed" class="w-full h-full relative">
          <div class="absolute top-3 left-0 right-0 z-20 flex items-center justify-center gap-6">
            <button id="feed-tab-foryou" type="button" onclick="setFeedMode('foryou')" class="flex flex-col items-center text-base font-extrabold text-white transition">
              <span>لك</span>
              <span id="feed-indicator-foryou" class="w-6 h-[2.5px] rounded-full bg-white mt-1"></span>
            </button>
            <button id="feed-tab-following" type="button" onclick="setFeedMode('following')" class="flex flex-col items-center text-sm font-medium text-white/65 transition">
              <span>متابعة</span>
              <span id="feed-indicator-following" class="w-6 h-[2.5px] rounded-full bg-transparent mt-1"></span>
            </button>
          </div>

          <div id="vertical-feed-list" class="vertical-feed no-scrollbar"></div>
        </section>

        <!-- 2. شاشة اكتشف -->
        <section id="screen-discover" class="hidden w-full h-full flex flex-col bg-black">
          <div class="p-3.5 border-b border-white/10 bg-[#121212]">
            <div class="flex items-center gap-2 bg-black border border-white/15 rounded-xl px-3 py-2.5">
              <svg class="w-4 h-4 text-neutral-400 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
              </svg>
              <input id="discover-search-input" type="text" oninput="renderDiscover(this.value)" placeholder="ابحث بالوصف أو @handle..." class="bg-transparent text-xs text-white placeholder-neutral-500 focus:outline-none w-full" />
              <button id="discover-clear-btn" type="button" onclick="clearDiscover()" class="hidden text-[11px] text-neutral-400 hover:text-white">مسح</button>
            </div>
          </div>

          <div id="discover-results-grid" class="flex-1 overflow-y-auto no-scrollbar grid grid-cols-3 gap-[2px] p-[2px] content-start"></div>
        </section>

        <!-- 3. شاشة النشر من المعرض (+) -->
        <section id="screen-create" class="hidden w-full h-full flex flex-col bg-black p-5 overflow-y-auto no-scrollbar">
          <div class="flex items-center justify-between pb-3.5 border-b border-white/10">
            <div>
              <h2 class="text-base font-extrabold text-white">نشر فيديو على Setabae</h2>
              <p id="create-account-label" class="text-[11px] text-neutral-400 mt-0.5" dir="ltr"></p>
            </div>
            <button type="button" onclick="cancelCreateDraft()" class="text-xs font-bold text-neutral-400 hover:text-white">إلغاء</button>
          </div>

          <div class="flex-1 flex flex-col justify-between gap-4 my-4">
            <div class="space-y-4">
              <input id="gallery-input" type="file" accept="video/*" onchange="onGalleryFileSelected(event)" class="hidden" />

              <button type="button" onclick="triggerGalleryPicker()" class="w-full py-3 px-4 rounded-xl bg-[#121212] hover:bg-neutral-900 border border-dashed border-white/25 text-xs font-extrabold text-white flex items-center justify-center gap-2 transition">
                <svg class="w-5 h-5 text-[#25F4EE]" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                </svg>
                <span id="gallery-btn-text">اختيار فيديو من المعرض</span>
              </button>

              <div class="w-full h-56 rounded-2xl bg-[#121212] border border-white/10 flex items-center justify-center overflow-hidden relative">
                <div id="create-preview-empty" class="text-center px-4">
                  <p class="text-xs text-neutral-400">اختر ملف فيديو من المعرض لمعاينته</p>
                </div>
                <video id="create-preview-video" class="hidden w-full h-full object-contain bg-black" controls playsinline></video>
              </div>

              <div>
                <label for="create-desc-input" class="block text-xs font-bold text-neutral-300 mb-1.5">الوصف</label>
                <textarea id="create-desc-input" rows="2" placeholder="اكتب وصف الفيديو..." class="w-full bg-[#121212] border border-white/15 focus:border-[#FE2C55] rounded-xl p-3 text-xs text-white placeholder-neutral-500 focus:outline-none resize-none"></textarea>
              </div>

              <div>
                <label for="create-sound-input" class="block text-xs font-bold text-neutral-300 mb-1.5">الصوت / الموسيقى</label>
                <input id="create-sound-input" type="text" placeholder="الصوت الأصلي - Setabae" class="w-full bg-[#121212] border border-white/15 focus:border-[#FE2C55] rounded-xl px-3.5 py-2.5 text-xs text-white placeholder-neutral-500 focus:outline-none" />
              </div>
            </div>

            <button id="publish-video-btn" type="button" onclick="publishVideoPost()" disabled class="w-full bg-[#FE2C55] hover:bg-[#e12449] disabled:opacity-40 disabled:pointer-events-none active:scale-98 transition text-white font-extrabold text-sm py-3.5 rounded-xl">
              نشر الفيديو
            </button>
          </div>
        </section>

        <!-- 4. شاشة الرسائل -->
        <section id="screen-inbox" class="hidden w-full h-full flex flex-col bg-black">
          <div class="px-4 py-3.5 border-b border-white/10 flex items-center justify-between bg-[#121212]">
            <h2 class="text-base font-extrabold text-white">الرسائل</h2>
            <span class="text-[11px] text-neutral-400 font-bold">Setabae</span>
          </div>
          <div class="flex-1 flex flex-col items-center justify-center px-6 text-center">
            <div class="w-16 h-16 rounded-full bg-[#121212] border border-white/10 flex items-center justify-center mb-3 text-neutral-400">
              <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z"/>
              </svg>
            </div>
            <p class="text-xs font-bold text-neutral-400">لا توجد رسائل بعد</p>
          </div>
        </section>

        <!-- 5. شاشة الحساب (أنا) -->
        <section id="screen-profile" class="hidden w-full h-full flex flex-col bg-black overflow-y-auto no-scrollbar">
          <div class="px-4 py-3 border-b border-white/10 flex items-center justify-between bg-[#121212] sticky top-0 z-10">
            <span class="text-sm font-extrabold text-white">أنا</span>
            <button type="button" onclick="openAccountModal(false)" class="text-[11px] font-extrabold text-[#25F4EE] hover:underline">
              + حساب جديد
            </button>
          </div>

          <!-- حالة عدم وجود حساب بعد -->
          <div id="profile-uncreated-state" class="flex-1 flex flex-col items-center justify-center px-6 text-center">
            <div class="w-20 h-20 rounded-full bg-[#121212] border border-white/15 flex items-center justify-center mb-4 text-neutral-300">
              <svg class="w-10 h-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
              </svg>
            </div>
            <h3 class="text-base font-extrabold text-white mb-1.5">لا يوجد حساب بعد</h3>
            <p class="text-xs text-neutral-400 leading-relaxed mb-5 max-w-[265px]">
              أنشئ حسابك على Setabae ليبدأ بـ 0 متابعين و0 متابَعون و0 إعجابات و0 فيديوهات.
            </p>
            <button type="button" onclick="openAccountModal(false)" class="w-full max-w-[250px] bg-[#FE2C55] hover:bg-[#e12449] active:scale-98 transition text-white font-extrabold text-xs py-3.5 px-4 rounded-xl">
              إنشاء حساب
            </button>
          </div>

          <!-- حالة الحساب المنشأ + التبديل بين الحسابات المنشأة على الجهاز -->
          <div id="profile-created-state" class="hidden flex-1 flex flex-col">
            <div class="flex flex-col items-center pt-4 pb-3 px-4">
              <div id="profile-avatar" class="w-20 h-20 rounded-full bg-[#FE2C55] flex items-center justify-center text-3xl font-black text-white mb-2">
                S
              </div>
              <div id="profile-display-name" class="text-sm font-extrabold text-white"></div>
              <div id="profile-handle" class="text-[11px] text-neutral-400 mt-0.5" dir="ltr"></div>
              <p id="profile-bio" class="text-xs text-neutral-300 text-center mt-1.5 max-w-[280px] leading-relaxed"></p>

              <!-- العدادات الفعلية للحساب النشط -->
              <div class="w-full grid grid-cols-4 gap-1 my-3.5 py-2.5 bg-[#121212] border border-white/10 rounded-2xl text-center">
                <div>
                  <div id="stat-following" class="text-sm font-extrabold text-white">0</div>
                  <div class="text-[10px] text-neutral-400">متابَعون</div>
                </div>
                <div>
                  <div id="stat-followers" class="text-sm font-extrabold text-white">0</div>
                  <div class="text-[10px] text-neutral-400">متابعون</div>
                </div>
                <div>
                  <div id="stat-likes" class="text-sm font-extrabold text-white">0</div>
                  <div class="text-[10px] text-neutral-400">إعجابات</div>
                </div>
                <div>
                  <div id="stat-videos" class="text-sm font-extrabold text-white">0</div>
                  <div class="text-[10px] text-neutral-400">فيديوهات</div>
                </div>
              </div>

              <div class="flex items-center justify-center gap-2 w-full">
                <button type="button" onclick="openEditActiveAccountModal()" class="bg-[#121212] hover:bg-neutral-900 border border-white/15 text-white font-bold text-xs px-3.5 py-2 rounded-lg transition">
                  تعديل الحساب
                </button>
                <button type="button" onclick="openAccountModal(false)" class="bg-[#121212] hover:bg-neutral-900 border border-white/15 text-[#25F4EE] font-bold text-xs px-3.5 py-2 rounded-lg transition">
                  + حساب جديد
                </button>
                <button type="button" onclick="openCreateFromAccount()" class="bg-[#FE2C55] hover:bg-[#e12449] text-white font-extrabold text-xs px-4 py-2 rounded-lg transition">
                  + نشر
                </button>
              </div>

              <!-- قائمة تبديل الحسابات المنشأة على هذا الجهاز -->
              <div id="accounts-switcher-bar" class="w-full mt-3 pt-3 border-t border-white/10">
                <div class="text-[11px] font-bold text-neutral-400 mb-2">الحسابات على الجهاز</div>
                <div id="accounts-switcher-list" class="flex items-center gap-2 overflow-x-auto no-scrollbar pb-1"></div>
              </div>
            </div>

            <!-- تبويبات فيديوهات الحساب والمحفوظات -->
            <div class="grid grid-cols-2 border-y border-white/10 bg-[#121212]/70">
              <button id="profile-tab-mine" type="button" onclick="setProfileTab('mine')" class="py-2.5 text-xs font-extrabold text-white border-b-2 border-white transition">
                فيديوهاتي (<span id="count-tab-mine">0</span>)
              </button>
              <button id="profile-tab-saved" type="button" onclick="setProfileTab('saved')" class="py-2.5 text-xs font-bold text-neutral-500 border-b-2 border-transparent transition">
                المحفوظات (<span id="count-tab-saved">0</span>)
              </button>
            </div>

            <div id="profile-grid" class="grid grid-cols-3 gap-[2px] p-[2px] flex-1 content-start"></div>
          </div>
        </section>

        <!-- نافذة إنشاء حساب جديد -->
        <div id="account-create-modal" class="hidden absolute inset-0 z-50 flex flex-col justify-end bg-black/80 backdrop-blur-[2px]">
          <div onclick="closeAccountCreateModal()" class="flex-1"></div>
          <div class="bg-[#121212] border-t border-white/15 rounded-t-3xl p-5 slide-up-sheet space-y-3.5">
            <div class="w-10 h-1 bg-neutral-700 rounded-full mx-auto"></div>
            <div class="text-center">
              <h3 class="text-base font-extrabold text-white">إنشاء حساب على Setabae</h3>
              <p class="text-xs text-neutral-400 mt-1">يبدأ الحساب بـ 0 متابعين و0 متابَعون و0 إعجابات</p>
            </div>

            <div>
              <label for="acc-name-input" class="block text-xs font-bold text-neutral-300 mb-1">الاسم الظاهر</label>
              <input id="acc-name-input" type="text" placeholder="اكتب اسمك..." class="w-full bg-black border border-white/15 focus:border-[#FE2C55] rounded-xl px-3.5 py-2.5 text-xs text-white placeholder-neutral-500 focus:outline-none" />
            </div>

            <div>
              <label for="acc-handle-input" class="block text-xs font-bold text-neutral-300 mb-1">اسم المستخدم (@handle)</label>
              <input id="acc-handle-input" type="text" dir="ltr" placeholder="@username" class="w-full bg-black border border-white/15 focus:border-[#FE2C55] rounded-xl px-3.5 py-2.5 text-xs text-white placeholder-neutral-500 focus:outline-none" />
            </div>

            <div>
              <label for="acc-bio-input" class="block text-xs font-bold text-neutral-300 mb-1">نبذة تعريفية (اختياري)</label>
              <input id="acc-bio-input" type="text" placeholder="نبذة قصيرة..." class="w-full bg-black border border-white/15 focus:border-[#FE2C55] rounded-xl px-3.5 py-2.5 text-xs text-white placeholder-neutral-500 focus:outline-none" />
            </div>

            <button type="button" onclick="submitCreateAccount()" class="w-full bg-[#FE2C55] hover:bg-[#e12449] active:scale-98 transition text-white font-extrabold text-sm py-3 rounded-xl">
              حفظ الحساب
            </button>
            <button type="button" onclick="closeAccountCreateModal()" class="w-full py-2 text-xs font-bold text-neutral-400 hover:text-white">
              إلغاء
            </button>
          </div>
        </div>

        <!-- نافذة تعديل الحساب النشط -->
        <div id="account-edit-modal" class="hidden absolute inset-0 z-50 flex flex-col justify-end bg-black/80 backdrop-blur-[2px]">
          <div onclick="closeAccountEditModal()" class="flex-1"></div>
          <div class="bg-[#121212] border-t border-white/15 rounded-t-3xl p-5 slide-up-sheet space-y-3">
            <div class="w-10 h-1 bg-neutral-700 rounded-full mx-auto"></div>
            <h3 class="text-sm font-extrabold text-white text-center">تعديل الحساب</h3>

            <div>
              <label for="edit-acc-name" class="block text-xs font-bold text-neutral-300 mb-1">الاسم الظاهر</label>
              <input id="edit-acc-name" type="text" class="w-full bg-black border border-white/15 focus:border-[#FE2C55] rounded-xl px-3.5 py-2 text-xs text-white focus:outline-none" />
            </div>

            <div>
              <label for="edit-acc-handle" class="block text-xs font-bold text-neutral-300 mb-1">اسم المستخدم (@handle)</label>
              <input id="edit-acc-handle" type="text" dir="ltr" class="w-full bg-black border border-white/15 focus:border-[#FE2C55] rounded-xl px-3.5 py-2 text-xs text-white focus:outline-none" />
            </div>

            <div>
              <label for="edit-acc-bio" class="block text-xs font-bold text-neutral-300 mb-1">نبذة تعريفية</label>
              <textarea id="edit-acc-bio" rows="2" class="w-full bg-black border border-white/15 focus:border-[#FE2C55] rounded-xl p-3 text-xs text-white focus:outline-none resize-none"></textarea>
            </div>

            <div class="flex items-center justify-end gap-2 pt-1">
              <button type="button" onclick="closeAccountEditModal()" class="px-4 py-2 rounded-xl bg-neutral-800 text-xs font-bold text-neutral-300">إلغاء</button>
              <button type="button" onclick="saveAccountEdit()" class="px-4 py-2 rounded-xl bg-[#FE2C55] text-xs font-extrabold text-white">حفظ</button>
            </div>
          </div>
        </div>

        <!-- نافذة التعليقات -->
        <div id="comments-modal" class="hidden absolute inset-0 z-40 flex flex-col justify-end bg-black/70 backdrop-blur-[1px]">
          <div onclick="closeCommentsModal()" class="flex-1"></div>
          <div class="bg-[#121212] border-t border-white/15 rounded-t-3xl h-[62%] p-4 flex flex-col slide-up-sheet">
            <div class="w-10 h-1 bg-neutral-700 rounded-full mx-auto mb-2.5"></div>
            <div class="flex items-center justify-between pb-2.5 border-b border-white/10">
              <span class="w-5"></span>
              <h4 id="comments-modal-title" class="text-xs font-extrabold text-white">0 تعليق</h4>
              <button type="button" onclick="closeCommentsModal()" class="p-1 text-neutral-400 hover:text-white">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                </svg>
              </button>
            </div>

            <div id="comments-modal-list" class="flex-1 overflow-y-auto no-scrollbar py-3 flex flex-col gap-2.5"></div>

            <form onsubmit="addCommentToVideo(event)" class="pt-2.5 border-t border-white/10 flex items-center gap-2">
              <input id="comment-input" type="text" placeholder="أضف تعليقاً..." class="flex-1 bg-black border border-white/15 focus:border-[#FE2C55] rounded-full px-4 py-2 text-xs text-white placeholder-neutral-500 focus:outline-none" />
              <button type="submit" class="w-9 h-9 rounded-full bg-[#FE2C55] flex items-center justify-center text-white shrink-0 active:scale-90 transition">
                <svg class="w-4 h-4 rotate-180" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M2.01 21L23 12 2.01 3 2 10l15 2-15 2z"/>
                </svg>
              </button>
            </form>
          </div>
        </div>

        <!-- قائمة خيارات الفيديو المملوك (•••) -->
        <div id="video-menu-modal" class="hidden absolute inset-0 z-40 flex flex-col justify-end bg-black/70 backdrop-blur-[2px]">
          <div onclick="closeVideoMenuModal()" class="flex-1"></div>
          <div class="bg-[#121212] border-t border-white/15 rounded-t-3xl p-4 slide-up-sheet space-y-2">
            <div class="w-10 h-1 bg-neutral-700 rounded-full mx-auto mb-2"></div>
            <div id="video-menu-desc" class="text-xs text-neutral-400 text-center pb-2 border-b border-white/10 truncate"></div>

            <button type="button" onclick="openEditVideoModal(menuTargetVideoId)" class="w-full py-3 px-4 rounded-xl bg-black hover:bg-neutral-900 border border-white/10 text-xs font-extrabold text-white flex items-center gap-2.5 transition">
              <svg class="w-4 h-4 text-[#25F4EE]" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
              </svg>
              <span>تعديل الوصف</span>
            </button>

            <button type="button" onclick="openDeleteVideoModal(menuTargetVideoId)" class="w-full py-3 px-4 rounded-xl bg-rose-500/10 hover:bg-rose-500/20 border border-rose-500/30 text-xs font-extrabold text-rose-400 flex items-center gap-2.5 transition">
              <svg class="w-4 h-4 text-rose-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
              </svg>
              <span>حذف الفيديو</span>
            </button>

            <button type="button" onclick="closeVideoMenuModal()" class="w-full py-2.5 rounded-xl bg-black text-xs font-bold text-neutral-400 hover:text-white transition">
              إلغاء
            </button>
          </div>
        </div>

        <!-- نافذة تعديل وصف الفيديو -->
        <div id="edit-video-modal" class="hidden absolute inset-0 z-50 flex items-center justify-center bg-black/80 p-4">
          <div class="w-full bg-[#121212] border border-white/15 rounded-2xl p-4 space-y-3">
            <h3 class="text-sm font-extrabold text-white">تعديل الوصف</h3>
            <textarea id="edit-video-textarea" rows="3" class="w-full bg-black border border-white/15 focus:border-[#FE2C55] rounded-xl p-3 text-xs text-white focus:outline-none resize-none"></textarea>
            <div class="flex items-center justify-end gap-2">
              <button type="button" onclick="closeEditVideoModal()" class="px-3.5 py-2 rounded-xl bg-neutral-800 text-xs font-bold text-neutral-300">إلغاء</button>
              <button type="button" onclick="saveEditedVideoDesc()" class="px-4 py-2 rounded-xl bg-[#FE2C55] text-xs font-extrabold text-white">حفظ</button>
            </div>
          </div>
        </div>

        <!-- نافذة تأكيد حذف الفيديو -->
        <div id="delete-video-modal" class="hidden absolute inset-0 z-50 flex items-center justify-center bg-black/80 p-4">
          <div class="w-full bg-[#121212] border border-white/15 rounded-2xl p-4 space-y-3 text-center">
            <h3 class="text-sm font-extrabold text-white">حذف الفيديو</h3>
            <p class="text-xs text-neutral-400">هل تريد حذف هذا الفيديو نهائياً؟</p>
            <div class="flex items-center justify-center gap-2 pt-1">
              <button type="button" onclick="closeDeleteVideoModal()" class="px-4 py-2 rounded-xl bg-neutral-800 text-xs font-bold text-neutral-300">إلغاء</button>
              <button type="button" onclick="confirmDeleteVideo()" class="px-4 py-2 rounded-xl bg-rose-600 hover:bg-rose-500 text-xs font-extrabold text-white">حذف</button>
            </div>
          </div>
        </div>

      </main>

      <!-- شريط التنقل السفلي: لك | اكتشف | + | الرسائل | أنا -->
      <nav class="h-16 bg-black border-t border-white/10 px-2 flex items-center justify-around shrink-0 z-30">
        <button id="nav-feed" type="button" onclick="switchTab('feed')" class="flex flex-col items-center justify-center gap-1 text-white w-14">
          <svg class="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
            <path d="M10 20v-6h4v6h5v-8h3L12 3 2 12h3v8z"/>
          </svg>
          <span class="text-[10px] font-bold">لك</span>
        </button>

        <button id="nav-discover" type="button" onclick="switchTab('discover')" class="flex flex-col items-center justify-center gap-1 text-neutral-500 w-14">
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
          </svg>
          <span class="text-[10px] font-bold">اكتشف</span>
        </button>

        <button id="nav-create" type="button" onclick="handleCreateAction()" aria-label="نشر فيديو" class="flex items-center justify-center active:scale-90 transition">
          <div class="relative w-12 h-8 flex items-center justify-center">
            <span class="absolute left-0.5 w-9 h-7 rounded-lg bg-[#25F4EE]"></span>
            <span class="absolute right-0.5 w-9 h-7 rounded-lg bg-[#FE2C55]"></span>
            <span class="relative w-9 h-7 rounded-lg bg-white flex items-center justify-center text-black">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.8" d="M12 4v16m8-8H4"/>
              </svg>
            </span>
          </div>
        </button>

        <button id="nav-inbox" type="button" onclick="switchTab('inbox')" class="flex flex-col items-center justify-center gap-1 text-neutral-500 w-14">
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z"/>
          </svg>
          <span class="text-[10px] font-bold">الرسائل</span>
        </button>

        <button id="nav-profile" type="button" onclick="switchTab('profile')" class="flex flex-col items-center justify-center gap-1 text-neutral-500 w-14">
          <svg class="w-6 h-6" fill="currentColor" viewBox="0 0 24 24">
            <path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z"/>
          </svg>
          <span class="text-[10px] font-bold">أنا</span>
        </button>
      </nav>

    </div>
  </div>

  <script>
    const STATE_KEY = 'setabae_state_v2';
    const IDB_NAME = 'SetabaeMediaDB';
    const IDB_STORE = 'videos';

    let db = null;
    let activeTab = 'feed';
    let feedMode = 'foryou'; // 'foryou' | 'following'
    let profileTab = 'mine'; // 'mine' | 'saved'

    // يبدأ بدون أي حساب أو فيديوهات مسبقة
    let accounts = []; // { id, name, handle, bio, followingHandles: [] }
    let activeAccountId = null;
    let videos = []; // { id, ownerAccountId, creatorName, creatorHandle, description, sound, likesCount, likedByHandles: [], comments: [{ id, authorName, authorHandle, text }], bookmarksCount, bookmarkedByHandles: [], mediaUrl }

    let draftFile = null;
    let draftUrl = null;
    let openCreateAfterAccount = false;

    let currentCommentsVideoId = null;
    let menuTargetVideoId = null;
    let editingVideoId = null;
    let deletingVideoId = null;
    let toastTimer = null;

    function showToast(msg) {
      const box = document.getElementById('setabae-toast');
      document.getElementById('setabae-toast-msg').textContent = msg;
      box.classList.remove('hidden');
      clearTimeout(toastTimer);
      toastTimer = setTimeout(() => box.classList.add('hidden'), 2200);
    }

    function hideToast() {
      document.getElementById('setabae-toast').classList.add('hidden');
    }

    function getActiveAccount() {
      return accounts.find(a => a.id === activeAccountId) || null;
    }

    function normalizeHandle(raw) {
      const clean = (raw || '').trim().replace(/\s+/g, '');
      if (!clean) return '@user';
      return clean.startsWith('@') ? clean : `@${clean}`;
    }

    // =========================================================
    // IndexedDB + localStorage persistence
    // =========================================================
    function openMediaDb() {
      return new Promise((resolve, reject) => {
        if (db) return resolve(db);
        const req = indexedDB.open(IDB_NAME, 1);
        req.onupgradeneeded = (e) => {
          const instance = e.target.result;
          if (!instance.objectStoreNames.contains(IDB_STORE)) {
            instance.createObjectStore(IDB_STORE);
          }
        };
        req.onsuccess = (e) => {
          db = e.target.result;
          resolve(db);
        };
        req.onerror = (e) => reject(e.target.error);
      });
    }

    async function putVideoBlob(id, blob) {
      const instance = await openMediaDb();
      return new Promise((resolve, reject) => {
        const tx = instance.transaction(IDB_STORE, 'readwrite');
        tx.objectStore(IDB_STORE).put(blob, id);
        tx.oncomplete = () => resolve();
        tx.onerror = (e) => reject(e.target.error);
      });
    }

    async function getVideoBlob(id) {
      const instance = await openMediaDb();
      return new Promise((resolve, reject) => {
        const tx = instance.transaction(IDB_STORE, 'readonly');
        const req = tx.objectStore(IDB_STORE).get(id);
        req.onsuccess = () => resolve(req.result || null);
        req.onerror = (e) => reject(e.target.error);
      });
    }

    async function removeVideoBlob(id) {
      const instance = await openMediaDb();
      return new Promise((resolve, reject) => {
        const tx = instance.transaction(IDB_STORE, 'readwrite');
        tx.objectStore(IDB_STORE).delete(id);
        tx.oncomplete = () => resolve();
        tx.onerror = (e) => reject(e.target.error);
      });
    }

    function persistState() {
      const data = {
        accounts,
        activeAccountId,
        videos: videos.map(({ mediaUrl, ...meta }) => meta)
      };
      localStorage.setItem(STATE_KEY, JSON.stringify(data));
    }

    async function restoreState() {
      try {
        const raw = localStorage.getItem(STATE_KEY);
        if (!raw) return;
        const parsed = JSON.parse(raw);

        accounts = Array.isArray(parsed.accounts) ? parsed.accounts : [];
        activeAccountId = parsed.activeAccountId || (accounts[0] ? accounts[0].id : null);

        const rawVideos = Array.isArray(parsed.videos) ? parsed.videos : [];
        const loaded = [];
        for (const item of rawVideos) {
          try {
            const blob = await getVideoBlob(item.id);
            if (blob) {
              loaded.push({
                ...item,
                likedByHandles: Array.isArray(item.likedByHandles) ? item.likedByHandles : [],
                bookmarkedByHandles: Array.isArray(item.bookmarkedByHandles) ? item.bookmarkedByHandles : [],
                comments: Array.isArray(item.comments) ? item.comments : [],
                mediaUrl: URL.createObjectURL(blob)
              });
            }
          } catch (_) {}
        }
        videos = loaded;
      } catch (_) {
        accounts = [];
        activeAccountId = null;
        videos = [];
      }
    }

    // =========================================================
    // الحسابات على الجهاز وإنشاؤها والتبديل بينها
    // =========================================================
    function openAccountModal(afterCreateOpenUpload = false) {
      openCreateAfterAccount = afterCreateOpenUpload;
      document.getElementById('acc-name-input').value = '';
      document.getElementById('acc-handle-input').value = '';
      document.getElementById('acc-bio-input').value = '';
      document.getElementById('account-create-modal').classList.remove('hidden');
    }

    function closeAccountCreateModal() {
      openCreateAfterAccount = false;
      document.getElementById('account-create-modal').classList.add('hidden');
    }

    function submitCreateAccount() {
      const nameVal = document.getElementById('acc-name-input').value.trim();
      const handleVal = normalizeHandle(document.getElementById('acc-handle-input').value);
      const bioVal = document.getElementById('acc-bio-input').value.trim();

      if (!nameVal) {
        showToast('أدخل الاسم الظاهر أولاً');
        return;
      }

      const existingSameHandle = accounts.find(a => a.handle.toLowerCase() === handleVal.toLowerCase());
      if (existingSameHandle) {
        activeAccountId = existingSameHandle.id;
        persistState();
        const shouldOpenUpload = openCreateAfterAccount;
        closeAccountCreateModal();
        renderAll();
        if (shouldOpenUpload) switchTab('create');
        return;
      }

      const newAcc = {
        id: `acc_${Date.now()}_${Math.random().toString(36).slice(2, 6)}`,
        name: nameVal,
        handle: handleVal,
        bio: bioVal,
        followingHandles: []
      };

      accounts.push(newAcc);
      activeAccountId = newAcc.id;
      persistState();

      const shouldOpenUpload = openCreateAfterAccount;
      closeAccountCreateModal();
      renderAll();
      showToast('تم إنشاء الحساب');

      if (shouldOpenUpload) {
        switchTab('create');
      }
    }

    function switchActiveAccount(accId) {
      if (!accounts.some(a => a.id === accId)) return;
      activeAccountId = accId;
      persistState();
      renderAll();
      const current = getActiveAccount();
      if (current) showToast(`تم التبديل إلى ${current.handle}`);
    }

    function openEditActiveAccountModal() {
      const acc = getActiveAccount();
      if (!acc) return;
      document.getElementById('edit-acc-name').value = acc.name;
      document.getElementById('edit-acc-handle').value = acc.handle;
      document.getElementById('edit-acc-bio').value = acc.bio || '';
      document.getElementById('account-edit-modal').classList.remove('hidden');
    }

    function closeAccountEditModal() {
      document.getElementById('account-edit-modal').classList.add('hidden');
    }

    function saveAccountEdit() {
      const acc = getActiveAccount();
      if (!acc) return;

      const updatedName = document.getElementById('edit-acc-name').value.trim() || acc.name;
      const updatedHandle = normalizeHandle(document.getElementById('edit-acc-handle').value);
      const updatedBio = document.getElementById('edit-acc-bio').value.trim();

      const oldHandle = acc.handle;
      acc.name = updatedName;
      acc.handle = updatedHandle;
      acc.bio = updatedBio;

      videos.forEach(v => {
        if (v.ownerAccountId === acc.id) {
          v.creatorName = updatedName;
          v.creatorHandle = updatedHandle;
        }
        if (Array.isArray(v.likedByHandles)) {
          v.likedByHandles = v.likedByHandles.map(h => (h === oldHandle ? updatedHandle : h));
        }
        if (Array.isArray(v.bookmarkedByHandles)) {
          v.bookmarkedByHandles = v.bookmarkedByHandles.map(h => (h === oldHandle ? updatedHandle : h));
        }
      });

      persistState();
      closeAccountEditModal();
      renderAll();
      showToast('تم حفظ تعديلات الحساب');
    }

    // =========================================================
    // التنقل بين الشاشات وإدارة تشغيل الفيديو النشط فقط
    // =========================================================
    function switchTab(tab) {
      activeTab = tab;
      ['feed', 'discover', 'create', 'inbox', 'profile'].forEach(key => {
        document.getElementById(`screen-${key}`).classList.add('hidden');
        const navEl = document.getElementById(`nav-${key}`);
        if (navEl) {
          navEl.classList.remove('text-white');
          navEl.classList.add('text-neutral-500');
        }
      });

      document.getElementById(`screen-${tab}`).classList.remove('hidden');
      const activeNav = document.getElementById(`nav-${tab}`);
      if (activeNav) {
        activeNav.classList.remove('text-neutral-500');
        activeNav.classList.add('text-white');
      }

      if (tab === 'feed') {
        updateActiveSlidePlayback();
      } else {
        pauseAllFeedVideos();
      }
    }

    function handleCreateAction() {
      if (!getActiveAccount()) {
        openAccountModal(true);
        return;
      }
      switchTab('create');
    }

    function openCreateFromAccount() {
      if (!getActiveAccount()) {
        openAccountModal(true);
        return;
      }
      switchTab('create');
    }

    // =========================================================
    // نشر الفيديو من المعرض
    // =========================================================
    function triggerGalleryPicker() {
      document.getElementById('gallery-input').click();
    }

    function onGalleryFileSelected(event) {
      const file = event.target.files && event.target.files[0];
      if (!file) return;

      if (draftUrl) {
        URL.revokeObjectURL(draftUrl);
        draftUrl = null;
      }

      draftFile = file;
      draftUrl = URL.createObjectURL(file);

      const preview = document.getElementById('create-preview-video');
      const emptyBox = document.getElementById('create-preview-empty');
      const publishBtn = document.getElementById('publish-video-btn');
      const btnText = document.getElementById('gallery-btn-text');

      emptyBox.classList.add('hidden');
      preview.src = draftUrl;
      preview.classList.remove('hidden');
      preview.load();
      preview.play().catch(() => {});

      btnText.textContent = `تغيير الفيديو (${file.name})`;
      publishBtn.disabled = false;
    }

    function resetCreateForm() {
      const preview = document.getElementById('create-preview-video');
      preview.pause();
      preview.removeAttribute('src');
      preview.load();
      preview.classList.add('hidden');

      if (draftUrl) {
        URL.revokeObjectURL(draftUrl);
        draftUrl = null;
      }

      draftFile = null;
      document.getElementById('gallery-input').value = '';
      document.getElementById('create-desc-input').value = '';
      document.getElementById('create-sound-input').value = '';
      document.getElementById('create-preview-empty').classList.remove('hidden');
      document.getElementById('gallery-btn-text').textContent = 'اختيار فيديو من المعرض';
      document.getElementById('publish-video-btn').disabled = true;
    }

    function cancelCreateDraft() {
      resetCreateForm();
      switchTab('feed');
    }

    async function publishVideoPost() {
      const acc = getActiveAccount();
      if (!acc) {
        openAccountModal(true);
        return;
      }
      if (!draftFile) {
        showToast('اختر فيديو من المعرض أولاً');
        return;
      }

      const desc = document.getElementById('create-desc-input').value.trim() || 'فيديو على Setabae';
      const sound = document.getElementById('create-sound-input').value.trim() || `الصوت الأصلي - ${acc.handle}`;
      const videoId = `vid_${Date.now()}_${Math.random().toString(36).slice(2, 6)}`;

      try {
        await putVideoBlob(videoId, draftFile);
        const mediaUrl = URL.createObjectURL(draftFile);

        const newVideo = {
          id: videoId,
          ownerAccountId: acc.id,
          creatorName: acc.name,
          creatorHandle: acc.handle,
          description: desc,
          sound,
          likesCount: 0,
          likedByHandles: [],
          bookmarksCount: 0,
          bookmarkedByHandles: [],
          comments: [],
          mediaUrl
        };

        videos.unshift(newVideo);
        persistState();

        resetCreateForm();
        setFeedMode('foryou');
        renderAll();
        switchTab('feed');

        const feedEl = document.getElementById('vertical-feed-list');
        feedEl.scrollTop = 0;
        updateActiveSlidePlayback();
        showToast('تم نشر الفيديو');
      } catch (_) {
        showToast('تعذر حفظ الفيديو');
      }
    }

    // =========================================================
    // عرض الفيديوهات العمودية وتشغيل الفيديو النشط فقط
    // =========================================================
    function setFeedMode(mode) {
      feedMode = mode;
      const fyBtn = document.getElementById('feed-tab-foryou');
      const folBtn = document.getElementById('feed-tab-following');
      const fyBar = document.getElementById('feed-indicator-foryou');
      const folBar = document.getElementById('feed-indicator-following');

      if (mode === 'following') {
        folBtn.className = 'flex flex-col items-center text-base font-extrabold text-white transition';
        fyBtn.className = 'flex flex-col items-center text-sm font-medium text-white/65 transition';
        folBar.className = 'w-6 h-[2.5px] rounded-full bg-white mt-1';
        fyBar.className = 'w-6 h-[2.5px] rounded-full bg-transparent mt-1';
      } else {
        fyBtn.className = 'flex flex-col items-center text-base font-extrabold text-white transition';
        folBtn.className = 'flex flex-col items-center text-sm font-medium text-white/65 transition';
        fyBar.className = 'w-6 h-[2.5px] rounded-full bg-white mt-1';
        folBar.className = 'w-6 h-[2.5px] rounded-full bg-transparent mt-1';
      }

      renderFeed();
    }

    function getFeedVideos() {
      if (feedMode === 'following') {
        const acc = getActiveAccount();
        const followingSet = new Set(acc && Array.isArray(acc.followingHandles) ? acc.followingHandles : []);
        return videos.filter(v => followingSet.has(v.creatorHandle));
      }
      return videos;
    }

    function pauseAllFeedVideos() {
      document.querySelectorAll('.feed-video').forEach(vid => {
        vid.pause();
      });
    }

    function updateActiveSlidePlayback() {
      const feedEl = document.getElementById('vertical-feed-list');
      const slides = Array.from(document.querySelectorAll('.video-slide'));
      if (!slides.length || activeTab !== 'feed') {
        pauseAllFeedVideos();
        return;
      }

      const scrollPos = feedEl.scrollTop;
      const slideHeight = feedEl.clientHeight || 1;
      let activeIndex = Math.round(scrollPos / slideHeight);
      activeIndex = Math.max(0, Math.min(activeIndex, slides.length - 1));

      slides.forEach((slide, idx) => {
        const video = slide.querySelector('video.feed-video');
        const pauseOverlay = slide.querySelector('.slide-pause-indicator');
        if (!video) return;

        if (idx === activeIndex) {
          if (pauseOverlay) pauseOverlay.classList.add('hidden');
          video.play().catch(() => {});
        } else {
          video.pause();
          video.currentTime = 0;
          if (pauseOverlay) pauseOverlay.classList.add('hidden');
        }
      });
    }

    function toggleVideoTap(videoId) {
      const slide = document.querySelector(`.video-slide[data-video-id="${videoId}"]`);
      if (!slide) return;
      const video = slide.querySelector('video.feed-video');
      const pauseOverlay = slide.querySelector('.slide-pause-indicator');
      if (!video) return;

      if (video.paused) {
        video.play().catch(() => {});
        if (pauseOverlay) pauseOverlay.classList.add('hidden');
      } else {
        video.pause();
        if (pauseOverlay) pauseOverlay.classList.remove('hidden');
      }
    }

    function renderFeed() {
      const feedEl = document.getElementById('vertical-feed-list');
      const list = getFeedVideos();
      const activeAcc = getActiveAccount();
      const viewerHandle = activeAcc ? activeAcc.handle : '';
      const followingHandles = activeAcc && Array.isArray(activeAcc.followingHandles) ? activeAcc.followingHandles : [];

      if (!list.length) {
        const emptyText = feedMode === 'following'
          ? 'لا توجد فيديوهات من الحسابات المتابَعة حالياً'
          : 'لا توجد فيديوهات منشورة حالياً. اضغط (+) لاختيار فيديو من المعرض.';

        feedEl.innerHTML = `
          <div class="h-full flex flex-col items-center justify-center px-6 text-center">
            <div class="w-16 h-16 rounded-2xl bg-[#121212] border border-white/10 flex items-center justify-center mb-3.5 text-neutral-400">
              <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.8" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z"/>
              </svg>
            </div>
            <p class="text-xs font-bold text-neutral-400 leading-relaxed max-w-[260px]">${emptyText}</p>
          </div>
        `;
        return;
      }

      feedEl.innerHTML = list.map(v => {
        const isOwner = Boolean(activeAcc && v.ownerAccountId === activeAcc.id);
        const isLiked = viewerHandle ? v.likedByHandles.includes(viewerHandle) : false;
        const isBookmarked = viewerHandle ? v.bookmarkedByHandles.includes(viewerHandle) : false;
        const isFollowing = !isOwner && followingHandles.includes(v.creatorHandle);
        const creatorFollowers = getFollowersCountForHandle(v.creatorHandle);

        return `
          <div class="video-slide flex items-center justify-center" data-video-id="${v.id}">
            <video class="feed-video w-full h-full object-cover cursor-pointer" src="${v.mediaUrl}" loop playsinline onclick="toggleVideoTap('${v.id}')"></video>
            <div class="absolute inset-0 bg-gradient-to-t from-black/85 via-transparent to-black/35 pointer-events-none"></div>

            <div class="slide-pause-indicator hidden absolute inset-0 flex items-center justify-center pointer-events-none">
              <div class="w-14 h-14 rounded-full bg-black/60 flex items-center justify-center">
                <svg class="w-7 h-7 text-white" fill="currentColor" viewBox="0 0 24 24"><path d="M8 5v14l11-7z"/></svg>
              </div>
            </div>

            <!-- عمود التفاعل الجانبي بأسلوب تيك توك -->
            <div class="absolute left-3 bottom-16 z-20 flex flex-col items-center gap-3.5">
              <div class="relative mb-1 flex flex-col items-center">
                <div class="w-11 h-11 rounded-full bg-[#121212] border-2 border-white flex items-center justify-center font-extrabold text-sm text-white">
                  ${(v.creatorName || 'S').charAt(0).toUpperCase()}
                </div>
                ${!isOwner ? `
                  <button type="button" onclick="toggleFollowCreator('${v.creatorHandle}')" aria-label="متابعة" class="absolute -bottom-2 left-1/2 -translate-x-1/2 w-5 h-5 rounded-full ${isFollowing ? 'bg-emerald-500' : 'bg-[#FE2C55]'} text-white text-xs font-black flex items-center justify-center shadow">
                    ${isFollowing ? '✓' : '+'}
                  </button>
                ` : ''}
                <span class="text-[10px] text-white/80 font-bold mt-2.5">${creatorFollowers}</span>
              </div>

              <button type="button" onclick="toggleLike('${v.id}')" class="flex flex-col items-center gap-0.5">
                <svg id="like-icon-${v.id}" class="w-7 h-7 ${isLiked ? 'text-[#FE2C55] fill-current' : 'text-white'}" fill="${isLiked ? 
