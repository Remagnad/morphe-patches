package com.honeyspace.ui.common.quickoption;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.LayoutTransition;
import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ShortcutInfo;
import android.content.res.Resources;
import android.graphics.Insets;
import android.graphics.Outline;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.Rect;
import android.service.notification.StatusBarNotification;
import android.text.Editable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingUtil;
import com.android.systemui.plugins.subscreen.SubRoom;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.MultiWindowManagerWrapper;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.databinding.DeepShortcutContainerBinding;
import com.honeyspace.ui.common.databinding.QuickoptionNotificationBinding;
import com.honeyspace.ui.common.di.UiCommonEntryPoint;
import com.honeyspace.ui.common.di.UiCommonInjector;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import dagger.hilt.EntryPoints;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.d;
import mm.n;
import nm.o;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionPopup extends LinearLayout implements LogTag {
    private static final int BORDER_SHADOW_PADDING_PX = 3;
    private static final float BORDER_SHADOW_PADDING_PX_TASKBAR = 4.0f;
    public static final Companion Companion = new Companion(null);
    private ArrowView arrow;
    private BackgroundUtils backgroundUtils;
    private int deepShortcutCount;
    private GlobalOptionView globalOptionView;
    private GlobalSettingsDataSource globalSettingsDataSources;
    private um.a handleSoftKeyBoard;
    private final LayoutInflater inflater;
    private PointF lastTouchPoint;
    private final QuickOptionLayoutInfo layoutInfo;
    private List<? extends StatusBarNotification> notificationList;
    public PopupAnchorInfo originalItemInfo;
    public View originalItemView;
    private final ViewOutlineProvider outLineProvider;
    private int popupMoveDistance;
    private QuickOptionPopupPosition popupPosition;
    private QuickOptionAccessibilityUtil quickOptionAccessibilityUtil;
    private final d quickOptionBg$delegate;

    @Inject
    public QuickOptionColorUtils quickOptionColorUtils;
    private ViewGroup quickOptionContainer;
    private ViewGroup quickOptionContentView;
    private ViewGroup quickOptionRootView;

    @Inject
    public SALogging saLogging;
    public ViewGroup screen;
    private final String tag;
    private QuickOptionTitle titleView;
    private WindowOptions windowOptions;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.QuickOptionPopup$composeChildViews$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03011 extends k implements um.a {
        public static final C03011 INSTANCE = new C03011();

        public C03011() {
            super(0);
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m174invoke() {
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m174invoke();
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.QuickOptionPopup$populateAndShow$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03021 extends k implements um.c {
        final /* synthetic */ HoneyPot $honeyPot;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03021(HoneyPot honeyPot) {
            super(1);
            this.$honeyPot = honeyPot;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((StatusBarNotification) obj);
            return n.f17980a;
        }

        public final void invoke(StatusBarNotification statusBarNotification) {
            gi.k.m(statusBarNotification, "it");
            QuickOptionPopup.this.showNextNotification(statusBarNotification, this.$honeyPot);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.QuickOptionPopup$startPopupFolderTitleChangeFlow$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.QuickOptionPopup$startPopupFolderTitleChangeFlow$1", f = "QuickOptionPopup.kt", i = {}, l = {198}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03041 extends SuspendLambda implements e {
        int label;

        public C03041(Continuation<? super C03041> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return QuickOptionPopup.this.new C03041(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            BaseItem popupItemInfo;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                QuickOptionTitle quickOptionTitle = QuickOptionPopup.this.titleView;
                if (quickOptionTitle == null) {
                    gi.k.Z("titleView");
                    throw null;
                }
                QuickOptionTitleEditText folderTitleText = quickOptionTitle.getFolderTitleText();
                if (folderTitleText != null && (popupItemInfo = folderTitleText.getPopupItemInfo()) != null) {
                    QuickOptionPopup quickOptionPopup = QuickOptionPopup.this;
                    QuickOptionTitle quickOptionTitle2 = quickOptionPopup.titleView;
                    if (quickOptionTitle2 == null) {
                        gi.k.Z("titleView");
                        throw null;
                    }
                    QuickOptionTitleEditText folderTitleText2 = quickOptionTitle2.getFolderTitleText();
                    Editable text = folderTitleText2 != null ? folderTitleText2.getText() : null;
                    LogTagBuildersKt.info(quickOptionPopup, "startPopupFolderTitleChangeFlow " + ((Object) text));
                    MutableSharedFlow<CharSequence> updateLabel = ((FolderItem) popupItemInfo).getFolderEvent().getUpdateLabel();
                    String strValueOf = String.valueOf(text);
                    this.label = 1;
                    if (updateLabel.emit(strValueOf, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03041) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public QuickOptionPopup(Context context) {
        this(context, null, 0, 6, null);
        gi.k.m(context, "context");
    }

    private final void addArrow() {
        int height = this.layoutInfo.getArrowInfo$uicommon_release().getHeight();
        int width = this.layoutInfo.getArrowInfo$uicommon_release().getWidth();
        QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
        if (quickOptionPopupPosition == null) {
            gi.k.Z("popupPosition");
            throw null;
        }
        int arrowXPosition = quickOptionPopupPosition.getArrowXPosition();
        int measuredHeight = getMeasuredHeight();
        QuickOptionPopupPosition quickOptionPopupPosition2 = this.popupPosition;
        if (quickOptionPopupPosition2 == null) {
            gi.k.Z("popupPosition");
            throw null;
        }
        addArrow(width, height, arrowXPosition, measuredHeight, quickOptionPopupPosition2.isAboveAnchor());
        QuickOptionPopupPosition quickOptionPopupPosition3 = this.popupPosition;
        if (quickOptionPopupPosition3 != null) {
            adjustBgMarginForArrow(height, quickOptionPopupPosition3.isAboveAnchor());
        } else {
            gi.k.Z("popupPosition");
            throw null;
        }
    }

    private final void adjustBgMarginForArrow(int i6, boolean z2) {
        ViewGroup viewGroup = this.quickOptionContentView;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        ViewGroup viewGroup2 = this.quickOptionContainer;
        if (viewGroup2 == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams3 = viewGroup2.getLayoutParams();
        gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
        if (z2) {
            layoutParams2.bottomMargin -= i6;
        } else {
            layoutParams2.topMargin += i6;
            layoutParams4.topMargin -= i6;
        }
    }

    private final int adjustMoveDistance(int i6) {
        ArrowView arrowView = this.arrow;
        if (arrowView != null) {
            return getResources().getDimensionPixelSize(R.dimen.quick_option_keyboard_bottom_margin) + ((i6 - arrowView.getHeight()) - 3);
        }
        gi.k.Z("arrow");
        throw null;
    }

    private final void adjustPopupPosition(int i6) {
        QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
        if (quickOptionPopupPosition == null) {
            gi.k.Z("popupPosition");
            throw null;
        }
        quickOptionPopupPosition.setYPosition();
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        int height = getScreen().getHeight() - (this.layoutInfo.getHeight() + ((FrameLayout.LayoutParams) layoutParams).topMargin);
        if (i6 <= height) {
            this.popupMoveDistance = 0;
        } else {
            this.popupMoveDistance = adjustMoveDistance(i6 - height);
            popupMove(true);
        }
    }

    private final void adjustYPositionToAddArrow(boolean z2, int i6) {
        setMinimumHeight(getMeasuredHeight() + i6);
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams3 = viewGroup.getLayoutParams();
        gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
        if (z2) {
            layoutParams2.topMargin -= i6;
        } else {
            layoutParams4.topMargin += i6;
        }
    }

    private final void applyBackground() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        int measuredHeight = getScreen().getHeight() < getMeasuredHeight() ? layoutParams2.height : getMeasuredHeight();
        QuickOptionBackground quickOptionBg = getQuickOptionBg();
        Rect rect = new Rect(layoutParams2.leftMargin, getBackgroundTopMargin(layoutParams2.topMargin), layoutParams2.leftMargin + layoutParams2.width, getBackgroundTopMargin(layoutParams2.topMargin) + measuredHeight);
        QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
        if (quickOptionPopupPosition != null) {
            quickOptionBg.applyBackground(rect, quickOptionPopupPosition.isAboveAnchor());
        } else {
            gi.k.Z("popupPosition");
            throw null;
        }
    }

    private final void bringToFrontOfFolder() {
        setElevation(getContext().getResources().getDimensionPixelSize(R.dimen.quick_option_popup_elevation_folder));
    }

    public static /* synthetic */ void close$default(QuickOptionPopup quickOptionPopup, ViewGroup viewGroup, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            viewGroup = null;
        }
        quickOptionPopup.close(viewGroup);
    }

    public static /* synthetic */ void composeChildViews$default(QuickOptionPopup quickOptionPopup, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, um.a aVar, DisableCandidateAppCache disableCandidateAppCache, HoneySharedData honeySharedData, CoroutineScope coroutineScope, String str, List list, List list2, boolean z2, GlobalSettingsDataSource globalSettingsDataSource, int i6, BackgroundUtils backgroundUtils, ViewGroup viewGroup, um.a aVar2, boolean z3, int i10, Object obj) {
        quickOptionPopup.composeChildViews(popupAnchorInfo, honeyPot, aVar, disableCandidateAppCache, honeySharedData, coroutineScope, (i10 & 64) != 0 ? null : str, list, list2, z2, globalSettingsDataSource, i6, backgroundUtils, viewGroup, (i10 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? C03011.INSTANCE : aVar2, (i10 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? false : z3);
    }

    private final int getArrowXPosition(View view) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        return (((FrameLayout.LayoutParams) layoutParams).width / 2) - 3;
    }

    private final int getBackgroundTopMargin(int i6) {
        QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
        if (quickOptionPopupPosition == null) {
            gi.k.Z("popupPosition");
            throw null;
        }
        if (!quickOptionPopupPosition.isLocatedUpAndDown()) {
            return i6;
        }
        QuickOptionPopupPosition quickOptionPopupPosition2 = this.popupPosition;
        if (quickOptionPopupPosition2 != null) {
            return quickOptionPopupPosition2.isAboveAnchor() ? i6 - this.layoutInfo.getArrowInfo$uicommon_release().getHeight() : i6 + this.layoutInfo.getArrowInfo$uicommon_release().getHeight();
        }
        gi.k.Z("popupPosition");
        throw null;
    }

    private final int getPaddingInDp() {
        return (int) TypedValue.applyDimension(1, BORDER_SHADOW_PADDING_PX_TASKBAR, getResources().getDisplayMetrics());
    }

    private final QuickOptionBackground getQuickOptionBg() {
        return (QuickOptionBackground) this.quickOptionBg$delegate.getValue();
    }

    private final boolean isDefaultHome(Context context) {
        ComponentName homeActivities = PackageManagerWrapper.getInstance().getHomeActivities(new ArrayList());
        if (homeActivities == null) {
            return false;
        }
        return gi.k.d(context.getPackageName(), homeActivities.getPackageName());
    }

    private final boolean isFullScreen() {
        String lowerCase;
        int i6;
        String packageName;
        List<ActivityManager.RunningTaskInfo> visibleTasks = MultiWindowManagerWrapper.getInstance().getVisibleTasks();
        if (visibleTasks != null) {
            for (ActivityManager.RunningTaskInfo runningTaskInfo : visibleTasks) {
                if (runningTaskInfo.isRunning) {
                    ComponentName componentName = runningTaskInfo.baseActivity;
                    if (componentName == null || (packageName = componentName.getPackageName()) == null) {
                        lowerCase = null;
                    } else {
                        lowerCase = packageName.toLowerCase();
                        gi.k.l(lowerCase, "this as java.lang.String).toLowerCase()");
                    }
                    if (!dn.n.k0(lowerCase, WidgetSearchProvider.LAUNCHER_PACKAGE, false) && ((i6 = new Task.TaskKey(runningTaskInfo).windowingMode) == 1 || i6 == 6)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private final void onRemovedNotificationMainView() {
        QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
        if (quickOptionPopupPosition == null) {
            gi.k.Z("popupPosition");
            throw null;
        }
        boolean z2 = quickOptionPopupPosition.getLocationRelativeToAnchor() == 0;
        int dividerHeight = this.layoutInfo.getNotificationInfo$uicommon_release().getDividerHeight() + this.layoutInfo.getNotificationInfo$uicommon_release().getViewHeight();
        updateLayoutParamOnNotificationRemoved(z2, dividerHeight);
        updateArrowPosition(z2, dividerHeight);
    }

    private final void popupMove(boolean z2) {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        if (z2) {
            int i6 = layoutParams2.topMargin;
            if (i6 - this.popupMoveDistance < 0) {
                this.popupMoveDistance = i6 - 0;
            }
        }
        int i10 = layoutParams2.topMargin;
        int i11 = this.popupMoveDistance;
        if (z2) {
            i11 = -i11;
        }
        layoutParams2.topMargin = i10 + i11;
        setLayoutParams(layoutParams2);
        ArrowView arrowView = this.arrow;
        if (arrowView == null) {
            gi.k.Z("arrow");
            throw null;
        }
        arrowView.setVisibility(z2 ? 4 : 0);
        if (getOriginalItemInfo().isDockedTaskBarChild()) {
            return;
        }
        applyBackground();
    }

    private final void setEditFolderName(PopupAnchorInfo popupAnchorInfo) {
        if (popupAnchorInfo.isFolderItem()) {
            GlobalOptionView globalOptionView = this.globalOptionView;
            if (globalOptionView == null) {
                gi.k.Z("globalOptionView");
                throw null;
            }
            GlobalOption folderOption = globalOptionView.getFolderOption();
            gi.k.k(folderOption, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.EditFolderName");
            ((EditFolderName) folderOption).setFocusCallback(new EditFolderName.EditFolderFocusChangeListener() { // from class: com.honeyspace.ui.common.quickoption.QuickOptionPopup.setEditFolderName.1
                @Override // com.honeyspace.ui.common.quickoption.EditFolderName.EditFolderFocusChangeListener
                public void changeToEditMode() {
                    if (QuickOptionPopup.this.titleView == null) {
                        gi.k.Z("titleView");
                        throw null;
                    }
                    QuickOptionTitle quickOptionTitle = QuickOptionPopup.this.titleView;
                    if (quickOptionTitle != null) {
                        quickOptionTitle.performRequest();
                    } else {
                        gi.k.Z("titleView");
                        throw null;
                    }
                }
            });
        }
    }

    private final void setElevation() {
        ViewGroup viewGroup = this.quickOptionContentView;
        if (viewGroup != null) {
            viewGroup.setElevation(getContext().getResources().getDimensionPixelSize(R.dimen.quick_option_popup_elevation));
        } else {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
    }

    private final void setPaddingForShadow() {
        int measuredHeight;
        getLayoutParams().width += 6;
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
        if (quickOptionPopupPosition == null) {
            gi.k.Z("popupPosition");
            throw null;
        }
        if (quickOptionPopupPosition.isLocatedUpAndDown()) {
            measuredHeight = this.layoutInfo.getArrowInfo$uicommon_release().getHeight() + getMeasuredHeight() + 6;
        } else {
            measuredHeight = getMeasuredHeight() + 6;
        }
        layoutParams.height = measuredHeight;
        setPadding(3, 3, 3, 3);
    }

    private final void setShadow() {
        setPaddingForShadow();
        setElevation();
        bringToFrontOfFolder();
    }

    private final void setupContainerView() {
        this.quickOptionRootView = new FrameLayout(getContext());
        this.quickOptionContentView = new FrameLayout(getContext());
        ViewGroup viewGroup = this.quickOptionRootView;
        if (viewGroup == null) {
            gi.k.Z("quickOptionRootView");
            throw null;
        }
        addView(viewGroup);
        ViewGroup viewGroup2 = this.quickOptionRootView;
        if (viewGroup2 == null) {
            gi.k.Z("quickOptionRootView");
            throw null;
        }
        ViewGroup viewGroup3 = this.quickOptionContentView;
        if (viewGroup3 == null) {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
        viewGroup2.addView(viewGroup3);
        QuickOptionBackground quickOptionBg = getQuickOptionBg();
        ViewGroup viewGroup4 = this.quickOptionContentView;
        if (viewGroup4 == null) {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
        quickOptionBg.addToParentView(viewGroup4, getScreen().getWidth(), getScreen().getHeight());
        int i6 = R.layout.quickoption_container;
        ViewGroup viewGroup5 = this.quickOptionContentView;
        if (viewGroup5 == null) {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
        View viewInflateAndAdd = inflateAndAdd(i6, viewGroup5);
        gi.k.k(viewInflateAndAdd, "null cannot be cast to non-null type android.view.ViewGroup");
        ViewGroup viewGroup6 = (ViewGroup) viewInflateAndAdd;
        this.quickOptionContainer = viewGroup6;
        viewGroup6.setBackgroundColor(getQuickOptionColorUtils().getBackgroundColor());
    }

    private final void setupDeepShortcutView(List<ShortcutInfo> list, boolean z2, HoneyPot honeyPot, HoneySharedData honeySharedData) {
        this.deepShortcutCount = list.size();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        int i6 = R.layout.deep_shortcut_container;
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        DeepShortcutContainerBinding deepShortcutContainerBinding = (DeepShortcutContainerBinding) DataBindingUtil.inflate(layoutInflaterFrom, i6, viewGroup, true);
        deepShortcutContainerBinding.setDeepShortcuts(list);
        View root = deepShortcutContainerBinding.getRoot();
        gi.k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.DeepShortcutContainer");
        ((DeepShortcutContainer) root).bindDeepShortcut(z2, honeyPot, getQuickOptionColorUtils(), honeySharedData);
    }

    private final void setupNotificationView(List<? extends StatusBarNotification> list, HoneyPot honeyPot) {
        if (list.isEmpty()) {
            return;
        }
        this.notificationList = list;
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        int i6 = R.layout.quickoption_notification;
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        QuickoptionNotificationBinding quickoptionNotificationBinding = (QuickoptionNotificationBinding) DataBindingUtil.inflate(layoutInflaterFrom, i6, viewGroup, true);
        quickoptionNotificationBinding.setNotification(list.get(0));
        View root = quickoptionNotificationBinding.getRoot();
        NotificationView notificationView = root instanceof NotificationView ? (NotificationView) root : null;
        if (notificationView != null) {
            notificationView.inject(honeyPot);
        }
        View root2 = quickoptionNotificationBinding.getRoot();
        gi.k.k(root2, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.NotificationView");
        updateNotificationView((NotificationView) root2);
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        gi.k.l(context, "context");
        QuickOptionLoggerHelper quickOptionLoggerHelper = QuickOptionLoggerHelper.INSTANCE;
        SALogging.insertEventLog$default(saLogging, context, quickOptionLoggerHelper.getScreenIdForQuickOptions(honeyPot), SALogging.Constants.Event.VIEW_MAIN_NOTIFICATION, 0L, null, null, 56, null);
        if (list.size() > 1) {
            SALogging saLogging2 = getSaLogging();
            Context context2 = getContext();
            gi.k.l(context2, "context");
            SALogging.insertEventLog$default(saLogging2, context2, quickOptionLoggerHelper.getScreenIdForQuickOptions(honeyPot), SALogging.Constants.Event.VIEW_SUB_NOTIFICATION, 0L, null, null, 56, null);
        }
    }

    private final void setupTitleView(String str, int i6, boolean z2) {
        int i10 = getOriginalItemInfo().isFolderItem() ? R.layout.quickoption_folder_title : R.layout.quickoption_title;
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        QuickOptionTitle quickOptionTitle = (QuickOptionTitle) inflateAndAdd(i10, viewGroup);
        this.titleView = quickOptionTitle;
        if (quickOptionTitle == null) {
            gi.k.Z("titleView");
            throw null;
        }
        quickOptionTitle.init(getOriginalItemInfo(), i6, str, z2);
        QuickOptionTitle quickOptionTitle2 = this.titleView;
        if (quickOptionTitle2 == null) {
            gi.k.Z("titleView");
            throw null;
        }
        quickOptionTitle2.setBackgroundColor(getQuickOptionColorUtils().getForegroundColor());
        GlobalOptionView globalOptionView = this.globalOptionView;
        if (globalOptionView == null) {
            gi.k.Z("globalOptionView");
            throw null;
        }
        QuickOptionTitle quickOptionTitle3 = this.titleView;
        if (quickOptionTitle3 != null) {
            globalOptionView.addSideButton(quickOptionTitle3, getOriginalItemInfo());
        } else {
            gi.k.Z("titleView");
            throw null;
        }
    }

    private final void setupWindowOptions(WindowOptions windowOptions) {
        int i6 = R.layout.window_options;
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        View viewInflateAndAdd = inflateAndAdd(i6, viewGroup);
        viewInflateAndAdd.setBackgroundColor(getQuickOptionColorUtils().getForegroundColor());
        windowOptions.setupWindowOptions(viewInflateAndAdd);
    }

    private final void updateArrowPosition(boolean z2, int i6) {
        if (z2) {
            ArrowView arrowView = this.arrow;
            if (arrowView == null) {
                gi.k.Z("arrow");
                throw null;
            }
            ViewGroup.LayoutParams layoutParams = arrowView.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
            layoutParams2.topMargin -= i6;
            ArrowView arrowView2 = this.arrow;
            if (arrowView2 != null) {
                arrowView2.setLayoutParams(layoutParams2);
            } else {
                gi.k.Z("arrow");
                throw null;
            }
        }
    }

    private final void updateLayoutParamOnNotificationRemoved(boolean z2, int i6) {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        ViewGroup viewGroup = this.quickOptionContentView;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams3 = viewGroup.getLayoutParams();
        gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
        ViewGroup viewGroup2 = this.quickOptionRootView;
        if (viewGroup2 == null) {
            gi.k.Z("quickOptionRootView");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams5 = viewGroup2.getLayoutParams();
        gi.k.k(layoutParams5, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        ((LinearLayout.LayoutParams) layoutParams5).height -= i6;
        layoutParams4.height -= i6;
        layoutParams2.height -= i6;
        if (z2) {
            layoutParams2.topMargin += i6;
        }
    }

    private final void updateNotificationView(NotificationView notificationView) {
        notificationView.getLayoutParams().height = this.layoutInfo.getNotificationInfo$uicommon_release().getViewHeight();
        notificationView.setPaddingRelative(this.layoutInfo.getNotificationInfo$uicommon_release().getLeftPadding(), this.layoutInfo.getNotificationInfo$uicommon_release().getTopPadding(), this.layoutInfo.getNotificationInfo$uicommon_release().getRightPadding(), this.layoutInfo.getNotificationInfo$uicommon_release().getBottomPadding());
        notificationView.updateViews(this.layoutInfo.getNotificationInfo$uicommon_release().getIconSize(), this.layoutInfo.getNotificationInfo$uicommon_release().getTitleHeight(), this.layoutInfo.getNotificationInfo$uicommon_release().getContentHeight(), this.layoutInfo.getNotificationInfo$uicommon_release().getTitleTextSize(), this.layoutInfo.getNotificationInfo$uicommon_release().getContentTextSize());
    }

    public final void addArrowForPanel(View view) {
        gi.k.m(view, "view");
        int height = this.layoutInfo.getArrowInfo$uicommon_release().getHeight();
        addArrow(this.layoutInfo.getArrowInfo$uicommon_release().getWidth(), height, getArrowXPosition(view), getMeasuredHeight(), true);
        adjustBgMarginForArrow(height, true);
    }

    public final void adjustCornerRadius() {
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        viewGroup.setClipToOutline(true);
        ViewGroup viewGroup2 = this.quickOptionContentView;
        if (viewGroup2 == null) {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
        viewGroup2.setClipToOutline(true);
        getQuickOptionBg().adjustCornerRadius(this.outLineProvider);
        ViewGroup viewGroup3 = this.quickOptionContainer;
        if (viewGroup3 == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        viewGroup3.setOutlineProvider(this.outLineProvider);
        ViewGroup viewGroup4 = this.quickOptionContentView;
        if (viewGroup4 != null) {
            viewGroup4.setOutlineProvider(this.outLineProvider);
        } else {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
    }

    public final void animateOpen(ViewGroup viewGroup, final View view, final QuickOptionAccessibilityUtil quickOptionAccessibilityUtil) {
        gi.k.m(viewGroup, "root");
        gi.k.m(view, "view");
        gi.k.m(quickOptionAccessibilityUtil, "quickOptionAccessibilityUtil");
        if (!getOriginalItemInfo().isAppOverlayWindow()) {
            viewGroup.addView(getRootView());
        }
        AnimatorSet animatorSetCreateOpenAnimation = QuickOptionAnimationCreator.INSTANCE.createOpenAnimation(this);
        animatorSetCreateOpenAnimation.start();
        animatorSetCreateOpenAnimation.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.quickoption.QuickOptionPopup.animateOpen.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animation");
                QuickOptionPopup.this.setAlpha(1.0f);
                QuickOptionTitle quickOptionTitle = QuickOptionPopup.this.titleView;
                if (quickOptionTitle == null) {
                    gi.k.Z("titleView");
                    throw null;
                }
                if (quickOptionTitle.getChildAt(0) != null) {
                    QuickOptionAccessibilityUtil quickOptionAccessibilityUtil2 = quickOptionAccessibilityUtil;
                    QuickOptionTitle quickOptionTitle2 = QuickOptionPopup.this.titleView;
                    if (quickOptionTitle2 == null) {
                        gi.k.Z("titleView");
                        throw null;
                    }
                    View childAt = quickOptionTitle2.getChildAt(0);
                    gi.k.l(childAt, "titleView.getChildAt(0)");
                    quickOptionAccessibilityUtil2.requestAccessibilityFocus(childAt);
                }
                QuickOptionAccessibilityUtil quickOptionAccessibilityUtil3 = quickOptionAccessibilityUtil;
                View view2 = view;
                QuickOptionTitle quickOptionTitle3 = QuickOptionPopup.this.titleView;
                if (quickOptionTitle3 == null) {
                    gi.k.Z("titleView");
                    throw null;
                }
                String strTitleInfo = quickOptionTitle3.titleInfo();
                int i6 = QuickOptionPopup.this.deepShortcutCount;
                GlobalOptionView globalOptionView = QuickOptionPopup.this.globalOptionView;
                if (globalOptionView != null) {
                    quickOptionAccessibilityUtil3.announceQuickOptionOpen(view2, strTitleInfo, i6, globalOptionView.getGlobalOptionCount(), QuickOptionPopup.this.notificationList.size());
                } else {
                    gi.k.Z("globalOptionView");
                    throw null;
                }
            }
        });
    }

    public final void close(ViewGroup viewGroup) {
        if (viewGroup != null) {
            if (viewGroup.indexOfChild(this) != -1) {
                viewGroup.removeView(this);
            }
        } else {
            if (getScreen().indexOfChild(this) != -1) {
                getScreen().removeView(this);
            }
        }
    }

    public final void closeKeyboard() {
        QuickOptionTitle quickOptionTitle = this.titleView;
        if (quickOptionTitle != null) {
            quickOptionTitle.closeKeyboard();
        } else {
            gi.k.Z("titleView");
            throw null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:8:0x00b6  */
    public final void composeChildViews(PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, um.a aVar, DisableCandidateAppCache disableCandidateAppCache, HoneySharedData honeySharedData, CoroutineScope coroutineScope, String str, List<ShortcutInfo> list, List<? extends StatusBarNotification> list2, boolean z2, GlobalSettingsDataSource globalSettingsDataSource, int i6, BackgroundUtils backgroundUtils, ViewGroup viewGroup, um.a aVar2, boolean z3) {
        gi.k.m(popupAnchorInfo, "itemInfo");
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(aVar, "close");
        gi.k.m(disableCandidateAppCache, "disableCandidateAppCache");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(list, "deepShortcutList");
        gi.k.m(list2, SubRoom.EXTRA_VALUE_NOTIFICATION);
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(backgroundUtils, "backgroundUtil");
        gi.k.m(viewGroup, "screenView");
        gi.k.m(aVar2, "handleSoftKeyBoard");
        this.globalSettingsDataSources = globalSettingsDataSource;
        this.backgroundUtils = backgroundUtils;
        setScreen(viewGroup);
        setupContainerView();
        Context context = getContext();
        gi.k.l(context, "context");
        this.globalOptionView = new GlobalOptionView(context, this, honeyPot, aVar, disableCandidateAppCache, honeySharedData, coroutineScope);
        Context context2 = getContext();
        gi.k.l(context2, "context");
        this.windowOptions = new WindowOptions(context2, honeySharedData, honeyPot, popupAnchorInfo, aVar);
        setupTitleView(str, i6, z3);
        if (popupAnchorInfo.isApplicationItem() && !isMinimalBatteryUse()) {
            Context context3 = getContext();
            gi.k.l(context3, "context");
            if (isDefaultHome(context3)) {
                setupDeepShortcutView(list, z2, honeyPot, honeySharedData);
            } else if (popupAnchorInfo.isRunningTaskChild()) {
                setupDeepShortcutView(list, z2, honeyPot, honeySharedData);
            }
        } else if (popupAnchorInfo.isRunningTaskChild()) {
            setupDeepShortcutView(list, z2, honeyPot, honeySharedData);
        }
        if (popupAnchorInfo.isRunningTaskItem()) {
            WindowOptions windowOptions = this.windowOptions;
            if (windowOptions == null) {
                gi.k.Z("windowOptions");
                throw null;
            }
            setupWindowOptions(windowOptions);
        }
        if (!z2 && !popupAnchorInfo.isWidgetItem() && !popupAnchorInfo.isStackedWidgetItem()) {
            setupNotificationView(list2, honeyPot);
        }
        if (!isMinimalBatteryUse()) {
            Context context4 = getContext();
            gi.k.l(context4, "context");
            if (isDefaultHome(ContextExtensionKt.getHomeAppContext(context4)) && (!popupAnchorInfo.isDockedTaskBarChild() || !isFullScreen())) {
                GlobalOptionView globalOptionView = this.globalOptionView;
                if (globalOptionView == null) {
                    gi.k.Z("globalOptionView");
                    throw null;
                }
                globalOptionView.setupGlobalOptionContainer(getOriginalItemInfo());
            }
        }
        setEditFolderName(getOriginalItemInfo());
        this.handleSoftKeyBoard = aVar2;
        SALogging saLogging = getSaLogging();
        Context context5 = getContext();
        gi.k.l(context5, "context");
        QuickOptionLoggerHelper quickOptionLoggerHelper = QuickOptionLoggerHelper.INSTANCE;
        SALogging.insertEventLog$default(saLogging, context5, quickOptionLoggerHelper.getScreenId(honeyPot), quickOptionLoggerHelper.getEventId(popupAnchorInfo), 0L, null, null, 56, null);
    }

    public final boolean containsTouch(int i6, int i10) {
        Rect rect = new Rect();
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup != null) {
            viewGroup.getGlobalVisibleRect(rect);
            return rect.contains(i6, i10);
        }
        gi.k.Z("quickOptionContainer");
        throw null;
    }

    public final ComponentName getComponentName(PopupAnchorInfo popupAnchorInfo) {
        ComponentKey component;
        gi.k.m(popupAnchorInfo, "itemInfo");
        BaseItem itemInfo = popupAnchorInfo.getItemInfo();
        AppItem appItem = itemInfo instanceof AppItem ? (AppItem) itemInfo : null;
        if (appItem == null || (component = appItem.getComponent()) == null) {
            return null;
        }
        return component.getComponentName();
    }

    public final PopupAnchorInfo getOriginalItemInfo() {
        PopupAnchorInfo popupAnchorInfo = this.originalItemInfo;
        if (popupAnchorInfo != null) {
            return popupAnchorInfo;
        }
        gi.k.Z("originalItemInfo");
        throw null;
    }

    public final View getOriginalItemView() {
        View view = this.originalItemView;
        if (view != null) {
            return view;
        }
        gi.k.Z("originalItemView");
        throw null;
    }

    public final QuickOptionColorUtils getQuickOptionColorUtils() {
        QuickOptionColorUtils quickOptionColorUtils = this.quickOptionColorUtils;
        if (quickOptionColorUtils != null) {
            return quickOptionColorUtils;
        }
        gi.k.Z("quickOptionColorUtils");
        throw null;
    }

    public final SALogging getSaLogging() {
        SALogging sALogging = this.saLogging;
        if (sALogging != null) {
            return sALogging;
        }
        gi.k.Z("saLogging");
        throw null;
    }

    public final ViewGroup getScreen() {
        ViewGroup viewGroup = this.screen;
        if (viewGroup != null) {
            return viewGroup;
        }
        gi.k.Z(ParserConstants.ATTR_SCREEN);
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Integer getUserId(PopupAnchorInfo popupAnchorInfo) {
        ComponentKey component;
        gi.k.m(popupAnchorInfo, "itemInfo");
        BaseItem itemInfo = popupAnchorInfo.getItemInfo();
        AppItem appItem = itemInfo instanceof AppItem ? (AppItem) itemInfo : null;
        if (appItem == null || (component = appItem.getComponent()) == null) {
            return null;
        }
        return Integer.valueOf(component.getUserId());
    }

    public final <R extends View> R inflateAndAdd(int i6, ViewGroup viewGroup) {
        gi.k.m(viewGroup, "container");
        R r10 = (R) this.inflater.inflate(i6, viewGroup, false);
        viewGroup.addView(r10);
        return r10;
    }

    public final void inject(HoneyPot honeyPot) {
        gi.k.m(honeyPot, "honeyPot");
        HoneyComponent hiltComponent = honeyPot.getHiltComponent();
        if (hiltComponent != null) {
            ((UiCommonEntryPoint) EntryPoints.get(hiltComponent, UiCommonEntryPoint.class)).inject(this);
        }
        Object daggerComponent = honeyPot.getDaggerComponent();
        if (daggerComponent != null) {
            UiCommonInjector uiCommonInjector = daggerComponent instanceof UiCommonInjector ? (UiCommonInjector) daggerComponent : null;
            if (uiCommonInjector != null) {
                uiCommonInjector.inject(this);
            }
        }
    }

    public final boolean isMinimalBatteryUse() {
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSources;
        if (globalSettingsDataSource == null) {
            gi.k.Z("globalSettingsDataSources");
            throw null;
        }
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getMINIMAL_BATTERY_USE()).getValue();
        if (num != null && num.intValue() == 1) {
            return true;
        }
        GlobalSettingsDataSource globalSettingsDataSource2 = this.globalSettingsDataSources;
        if (globalSettingsDataSource2 != null) {
            Integer num2 = (Integer) globalSettingsDataSource2.get(globalSettingKeys.getEMERGENCY_MODE()).getValue();
            return num2 != null && num2.intValue() == 1;
        }
        gi.k.Z("globalSettingsDataSources");
        throw null;
    }

    @Override // android.view.View
    public WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        gi.k.j(windowInsets);
        if (windowInsets.isVisible(WindowInsets.Type.ime())) {
            Insets insets = windowInsets.getInsets(WindowInsets.Type.ime());
            gi.k.l(insets, "insets.getInsets(WindowInsets.Type.ime())");
            if (insets.bottom == getScreen().getHeight()) {
                return windowInsets;
            }
            adjustPopupPosition(insets.bottom);
        } else if (this.popupMoveDistance != 0) {
            popupMove(false);
            this.popupMoveDistance = 0;
        }
        this.handleSoftKeyBoard.mo181invoke();
        return windowInsets;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        gi.k.m(motionEvent, "event");
        return true;
    }

    public final void populateAndShow(PopupAnchorInfo popupAnchorInfo, View view, ViewGroup viewGroup, HoneyPot honeyPot, um.a aVar, DisableCandidateAppCache disableCandidateAppCache, HoneySharedData honeySharedData, CoroutineScope coroutineScope, String str, List<ShortcutInfo> list, List<? extends StatusBarNotification> list2, boolean z2, QuickOptionUtil quickOptionUtil, NotificationManager notificationManager, GlobalSettingsDataSource globalSettingsDataSource, BackgroundUtils backgroundUtils) {
        gi.k.m(popupAnchorInfo, "itemInfo");
        gi.k.m(view, "itemView");
        gi.k.m(viewGroup, "parent");
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(aVar, "close");
        gi.k.m(disableCandidateAppCache, "disableCandidateAppCache");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(list, "deepShortcutList");
        gi.k.m(list2, SubRoom.EXTRA_VALUE_NOTIFICATION);
        gi.k.m(quickOptionUtil, "quickOptionUtil");
        gi.k.m(notificationManager, "notificationManager");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        gi.k.m(backgroundUtils, "backgroundUtil");
        setOriginalItemInfo(popupAnchorInfo);
        setOriginalItemView(view);
        setScreen(viewGroup);
        setLayoutTransition(new LayoutTransition());
        getLayoutParams().width = getResources().getDimensionPixelSize(R.dimen.quick_option_large_width_dp);
        getLayoutParams().height = (int) (getScreen().getHeight() * 0.4f);
        QuickOptionLayoutInfo quickOptionLayoutInfo = this.layoutInfo;
        Context context = getContext();
        gi.k.l(context, "context");
        quickOptionLayoutInfo.updateLayoutInfo(context, getWidth(), getHeight());
        this.lastTouchPoint = quickOptionUtil.getTouchPoint();
        composeChildViews$default(this, popupAnchorInfo, honeyPot, aVar, disableCandidateAppCache, honeySharedData, coroutineScope, str, list, list2, z2, globalSettingsDataSource, getLayoutParams().width, backgroundUtils, viewGroup, null, false, 49152, null);
        measure(0, 0);
        updatePopupHeight(getMeasuredHeight());
        this.globalSettingsDataSources = globalSettingsDataSource;
        setContainerSize();
        setPopupPosition();
        applyBackground();
        QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
        if (quickOptionPopupPosition == null) {
            gi.k.Z("popupPosition");
            throw null;
        }
        if (quickOptionPopupPosition.isLocatedUpAndDown()) {
            addArrow();
        }
        adjustCornerRadius();
        setShadow();
        animateOpen(getScreen(), this, this.quickOptionAccessibilityUtil);
        notificationManager.onUpdateQuickOptionPopup(new C03021(honeyPot));
    }

    public final void setContainerSize() {
        ViewGroup viewGroup = this.quickOptionRootView;
        if (viewGroup == null) {
            gi.k.Z("quickOptionRootView");
            throw null;
        }
        viewGroup.getLayoutParams().width = getLayoutParams().width;
        ViewGroup viewGroup2 = this.quickOptionRootView;
        if (viewGroup2 == null) {
            gi.k.Z("quickOptionRootView");
            throw null;
        }
        viewGroup2.getLayoutParams().height = getMeasuredHeight();
        ViewGroup viewGroup3 = this.quickOptionContainer;
        if (viewGroup3 == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        viewGroup3.getLayoutParams().width = getLayoutParams().width;
        ViewGroup viewGroup4 = this.quickOptionContentView;
        if (viewGroup4 == null) {
            gi.k.Z("quickOptionContentView");
            throw null;
        }
        viewGroup4.getLayoutParams().height = getMeasuredHeight();
    }

    public final void setOriginalItemInfo(PopupAnchorInfo popupAnchorInfo) {
        gi.k.m(popupAnchorInfo, "<set-?>");
        this.originalItemInfo = popupAnchorInfo;
    }

    public final void setOriginalItemView(View view) {
        gi.k.m(view, "<set-?>");
        this.originalItemView = view;
    }

    public final void setPopupPosition() {
        Context context = getContext();
        gi.k.l(context, "context");
        this.popupPosition = new QuickOptionPopupPosition(context, getScreen(), getOriginalItemInfo(), getOriginalItemView(), this, this.lastTouchPoint);
    }

    public final void setQuickOptionColorUtils(QuickOptionColorUtils quickOptionColorUtils) {
        gi.k.m(quickOptionColorUtils, "<set-?>");
        this.quickOptionColorUtils = quickOptionColorUtils;
    }

    public final void setQuickOptionWindowBackground() {
        if (Rune.Companion.getSUPPORT_REALTIME_BLUR()) {
            SemBlurInfo semBlurInfoBuild = new SemBlurInfo.Builder(0).setRadius(getContext().getResources().getInteger(R.integer.panel_window_blur_radius)).setBackgroundColor(getQuickOptionColorUtils().getBackgroundColor()).setBackgroundCornerRadius(getContext().getResources().getDimension(R.dimen.quick_option_round_corner_radius)).build();
            ViewGroup viewGroup = this.quickOptionContainer;
            if (viewGroup != null) {
                viewGroup.semSetBlurInfo(semBlurInfoBuild);
            } else {
                gi.k.Z("quickOptionContainer");
                throw null;
            }
        }
    }

    public final void setQuickOptionWindowBackgroundCapturedBlur(Point point) {
        gi.k.m(point, SALoggingUtils.SA_POSITION);
        if (Rune.Companion.getSUPPORT_CAPTURED_BLUR()) {
            QuickOptionBackground quickOptionBg = getQuickOptionBg();
            int i6 = point.x;
            Rect rect = new Rect(i6, point.y, ((getLayoutParams().width + i6) - getPaddingLeft()) - getPaddingRight(), (point.y + getLayoutParams().height) - this.layoutInfo.getPopupGapBetweenIcon());
            QuickOptionPopupPosition quickOptionPopupPosition = this.popupPosition;
            if (quickOptionPopupPosition != null) {
                quickOptionBg.applyBackground(rect, quickOptionPopupPosition.isAboveAnchor());
            } else {
                gi.k.Z("popupPosition");
                throw null;
            }
        }
    }

    public final void setSaLogging(SALogging sALogging) {
        gi.k.m(sALogging, "<set-?>");
        this.saLogging = sALogging;
    }

    public final void setScreen(ViewGroup viewGroup) {
        gi.k.m(viewGroup, "<set-?>");
        this.screen = viewGroup;
    }

    public final void setShadowForTaskBar(int i6) {
        getLayoutParams().width = (getPaddingInDp() * 2) + i6;
        getLayoutParams().height = this.layoutInfo.getArrowInfo$uicommon_release().getHeight() + getMeasuredHeight() + 6;
        setElevation();
        bringToFrontOfFolder();
    }

    public final void showNextNotification(StatusBarNotification statusBarNotification, HoneyPot honeyPot) {
        int i6;
        gi.k.m(statusBarNotification, "sbn");
        gi.k.m(honeyPot, "honeyPot");
        int size = this.notificationList.size();
        int i10 = 0;
        while (true) {
            if (i10 >= size) {
                i6 = -1;
                break;
            }
            String key = statusBarNotification.getKey();
            StatusBarNotification statusBarNotification2 = this.notificationList.get(i10);
            if (gi.k.d(key, statusBarNotification2 != null ? statusBarNotification2.getKey() : null) && (i6 = i10 + 1) < this.notificationList.size()) {
                break;
            } else {
                i10++;
            }
        }
        ViewGroup viewGroup = this.quickOptionContainer;
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        if (viewGroup == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        ViewExtensionKt.removeFromParent(k9.a.A(viewGroup, viewGroup.getChildCount() - 2));
        if (i6 == -1) {
            onRemovedNotificationMainView();
            return;
        }
        QuickoptionNotificationBinding quickoptionNotificationBinding = (QuickoptionNotificationBinding) DataBindingUtil.inflate(LayoutInflater.from(getContext()), R.layout.quickoption_notification, null, false);
        quickoptionNotificationBinding.setNotification(this.notificationList.get(i6));
        View root = quickoptionNotificationBinding.getRoot();
        NotificationView notificationView = root instanceof NotificationView ? (NotificationView) root : null;
        if (notificationView != null) {
            notificationView.inject(honeyPot);
        }
        ViewGroup viewGroup2 = this.quickOptionContainer;
        if (viewGroup2 == null) {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
        View root2 = quickoptionNotificationBinding.getRoot();
        ViewGroup viewGroup3 = this.quickOptionContainer;
        if (viewGroup3 != null) {
            viewGroup2.addView(root2, viewGroup3.getChildCount() - 1);
        } else {
            gi.k.Z("quickOptionContainer");
            throw null;
        }
    }

    public final void startPopupFolderTitleChangeFlow() {
        QuickOptionTitle quickOptionTitle = this.titleView;
        if (quickOptionTitle == null) {
            gi.k.Z("titleView");
            throw null;
        }
        QuickOptionTitleEditText folderTitleText = quickOptionTitle.getFolderTitleText();
        boolean z2 = false;
        if (folderTitleText != null && !folderTitleText.isFocused()) {
            z2 = true;
        }
        if (z2) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new C03041(null), 3, null);
    }

    public final void updateLayoutInfo(Context context, int i6, int i10) {
        gi.k.m(context, "context");
        this.layoutInfo.updateLayoutInfo(context, i6, i10);
    }

    public final void updatePopupHeight(int i6) {
        this.layoutInfo.setHeight(i6);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public QuickOptionPopup(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        gi.k.m(context, "context");
    }

    public /* synthetic */ QuickOptionPopup(Context context, AttributeSet attributeSet, int i6, int i10, f fVar) {
        this(context, (i10 & 2) != 0 ? null : attributeSet, (i10 & 4) != 0 ? 0 : i6);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionPopup(final Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        gi.k.m(context, "context");
        this.tag = "QuickOptionPopup";
        this.lastTouchPoint = new PointF();
        this.notificationList = o.f18313e;
        this.quickOptionBg$delegate = gi.k.G(new QuickOptionPopup$quickOptionBg$2(this));
        this.handleSoftKeyBoard = QuickOptionPopup$handleSoftKeyBoard$1.INSTANCE;
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        gi.k.l(layoutInflaterFrom, "from(context)");
        this.inflater = layoutInflaterFrom;
        this.quickOptionAccessibilityUtil = new QuickOptionAccessibilityUtil(context);
        this.layoutInfo = QuickOptionLayoutInfo.Companion.getInstance(context);
        this.outLineProvider = new ViewOutlineProvider() { // from class: com.honeyspace.ui.common.quickoption.QuickOptionPopup.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view, Outline outline) {
                Resources resources;
                gi.k.m(view, "view");
                gi.k.m(outline, "outline");
                Context context2 = context;
                if (context2 == null || (resources = context2.getResources()) == null) {
                    return;
                }
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), resources.getDimensionPixelSize(R.dimen.quick_option_round_corner_radius));
            }
        };
    }

    private final void addArrow(int i6, int i10, int i11, int i12, boolean z2) {
        ArrowView arrowView = new ArrowView(getContext());
        this.arrow = arrowView;
        arrowView.initView(i6, i10, i11, i12, z2, getQuickOptionColorUtils());
        if (!getOriginalItemInfo().isAppOverlayWindow()) {
            adjustYPositionToAddArrow(z2, i10);
        }
        ViewGroup viewGroup = this.quickOptionRootView;
        if (viewGroup == null) {
            gi.k.Z("quickOptionRootView");
            throw null;
        }
        ArrowView arrowView2 = this.arrow;
        if (arrowView2 != null) {
            viewGroup.addView(arrowView2);
        } else {
            gi.k.Z("arrow");
            throw null;
        }
    }
}
