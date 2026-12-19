package com.honeyspace.ui.common.quickoption;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.UserHandle;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.quickoption.DeepShortcut;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.drag.OtherType;
import com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier;
import com.honeyspace.ui.common.iconview.IconView;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class DeepShortcutImpl implements DeepShortcut, LogTag {
    private um.a callOnClick;
    private um.a callOnStartDrag;

    @Inject
    public ClipDataHelper clipDataHelper;
    private final Context context;
    private final HoneyDataSource honeyDataSource;
    private final HoneySharedData honeySharedData;
    private final HoneySystemSource honeySystemSource;
    private int iconSize;
    private final SALogging saLogging;
    private final CoroutineScope scope;
    private final ShortcutDataSource shortcutDataSource;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.DeepShortcutImpl$setIconSizeUpdateHandler$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.DeepShortcutImpl$setIconSizeUpdateHandler$1", f = "DeepShortcutImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ int I$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = DeepShortcutImpl.this.new AnonymousClass1(continuation);
            anonymousClass1.I$0 = ((Number) obj).intValue();
            return anonymousClass1;
        }

        public final Object invoke(int i6, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(Integer.valueOf(i6), continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            DeepShortcutImpl.this.iconSize = this.I$0;
            return n.f17980a;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).intValue(), (Continuation<? super n>) obj2);
        }
    }

    @Inject
    public DeepShortcutImpl(@ApplicationContext Context context, HoneySharedData honeySharedData, ShortcutDataSource shortcutDataSource, HoneySystemSource honeySystemSource, HoneyDataSource honeyDataSource, CoroutineScope coroutineScope, SALogging sALogging) {
        k.m(context, "context");
        k.m(honeySharedData, "honeySharedData");
        k.m(shortcutDataSource, "shortcutDataSource");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(coroutineScope, "scope");
        k.m(sALogging, "saLogging");
        this.context = context;
        this.honeySharedData = honeySharedData;
        this.shortcutDataSource = shortcutDataSource;
        this.honeySystemSource = honeySystemSource;
        this.honeyDataSource = honeyDataSource;
        this.scope = coroutineScope;
        this.saLogging = sALogging;
        this.tag = "DeepShortcut";
        this.iconSize = 100;
        this.callOnStartDrag = DeepShortcutImpl$callOnStartDrag$1.INSTANCE;
        this.callOnClick = DeepShortcutImpl$callOnClick$1.INSTANCE;
        setIconSizeUpdateHandler();
    }

    private final IconView createDragIcon(int i6, Drawable drawable, String str) {
        IconView iconView = new IconView(this.context, null);
        iconView.setItemId(i6);
        iconView.setIcon(drawable);
        iconView.setLabel(str);
        iconView.setIconStyle(new IconStyle(167, false, 0, 0, 0, 0, 0.0f, false, 0.0f, 0.0f, 0.0f, 0, null, false, false, 32766, null));
        return iconView;
    }

    private final ShortcutItem createShortcutItem(ShortcutInfo shortcutInfo, Drawable drawable) {
        String uri = ShortcutKey.Companion.getIntent(shortcutInfo).toUri(0);
        k.l(uri, "ShortcutKey.getIntent(this).toUri(0)");
        UserHandle userHandle = shortcutInfo.getUserHandle();
        k.l(userHandle, "userHandle");
        return new ShortcutItem(this.honeyDataSource.getNewHoneyId(), new MutableLiveData(drawable), new MutableLiveData(shortcutInfo.getShortLabel()), null, null, null, null, null, null, null, null, null, null, uri, userHandle, null, 40952, null);
    }

    private final DeepShortcutIconSupplier getIconSupplier(ShortcutInfo shortcutInfo) {
        return new DeepShortcutIconSupplier(this.context, ShortcutKey.Companion.getShortcutKey(shortcutInfo), this.iconSize, this.shortcutDataSource, this.honeySystemSource, this.scope, null, null, 192, null);
    }

    private final Drawable getIconWithAppIcon(ShortcutInfo shortcutInfo) {
        return getIconSupplier(shortcutInfo).get();
    }

    private final void setIconSizeUpdateHandler() {
        Flow flowOnEach;
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.honeySharedData, "UpdateWorkspaceIconSize");
        if (event == null || (flowOnEach = FlowKt.onEach(event, new AnonymousClass1(null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, this.scope);
    }

    public final ClipDataHelper getClipDataHelper() {
        ClipDataHelper clipDataHelper = this.clipDataHelper;
        if (clipDataHelper != null) {
            return clipDataHelper;
        }
        k.Z("clipDataHelper");
        throw null;
    }

    public final Context getContext() {
        return this.context;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.sdk.quickoption.DeepShortcut
    public void onStartClick(um.a aVar) {
        k.m(aVar, "callback");
        this.callOnClick = aVar;
    }

    @Override // com.honeyspace.sdk.quickoption.DeepShortcut
    public void onStartDrag(um.a aVar) {
        k.m(aVar, "callback");
        this.callOnStartDrag = aVar;
    }

    public final void setClipDataHelper(ClipDataHelper clipDataHelper) {
        k.m(clipDataHelper, "<set-?>");
        this.clipDataHelper = clipDataHelper;
    }

    @Override // com.honeyspace.sdk.quickoption.DeepShortcut
    public void startClick() {
        this.callOnClick.mo181invoke();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.sdk.quickoption.DeepShortcut
    public void startDrag(View view, ShortcutInfo shortcutInfo) {
        k.m(view, "target");
        k.m(shortcutInfo, "shortcutInfo");
        LogTagBuildersKt.info(this, "startDrag, " + shortcutInfo);
        final Drawable iconWithAppIcon = getIconWithAppIcon(shortcutInfo);
        ShortcutItem shortcutItemCreateShortcutItem = createShortcutItem(shortcutInfo, iconWithAppIcon);
        int id2 = shortcutItemCreateShortcutItem.getId();
        CharSequence shortLabel = shortcutInfo.getShortLabel();
        k.k(shortLabel, "null cannot be cast to non-null type kotlin.String");
        final IconView iconViewCreateDragIcon = createDragIcon(id2, iconWithAppIcon, (String) shortLabel);
        ClipDescription clipDescription = new ClipDescription(ClipDataHelper.ADD_ICON_LABEL, new String[]{"text/vnd.android.intent"});
        Intent intent = new Intent();
        intent.putExtra("android.intent.extra.USER", Process.myUserHandle());
        ClipData clipData = new ClipData(clipDescription, new ClipData.Item(intent));
        getClipDataHelper().setClipDataView(view);
        View.DragShadowBuilder dragShadowBuilder = new View.DragShadowBuilder(iconViewCreateDragIcon) { // from class: com.honeyspace.ui.common.quickoption.DeepShortcutImpl$startDrag$shadowBuilder$1
            @Override // android.view.View.DragShadowBuilder
            public void onDrawShadow(Canvas canvas) {
                k.m(canvas, "canvas");
                iconWithAppIcon.setBounds(new Rect(0, 0, this.iconSize, this.iconSize));
                iconWithAppIcon.draw(canvas);
            }

            @Override // android.view.View.DragShadowBuilder
            public void onProvideShadowMetrics(Point point, Point point2) {
                k.m(point, "shadowSize");
                k.m(point2, "shadowTouchPoint");
                point.set(this.iconSize, this.iconSize);
                point2.set(this.iconSize / 2, this.iconSize / 2);
            }
        };
        DragInfo dragInfo = new DragInfo(uh.a.O(new DragItem(iconViewCreateDragIcon, shortcutItemCreateShortcutItem, null, null, 0, 28, null)), new DragType(null, null, OtherType.QUICK_OPTION, 0, null, 27, null), 0 == true ? 1 : 0, new DeepShortcutImpl$startDrag$dragInfo$1(this, shortcutInfo), 4, 0 == true ? 1 : 0);
        getClipDataHelper().setDragInfo(dragInfo);
        view.startDragAndDrop(clipData, dragShadowBuilder, dragInfo, 768);
        this.callOnStartDrag.mo181invoke();
    }
}
