package com.honeyspace.ui.common.iconview;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ShortcutInfo;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.UserHandle;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BitmapExtensionKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import gi.k;
import java.time.LocalDateTime;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class DeepShortcutIconSupplier implements IconSupplier, LogTag {
    public static final float BADGE_ICON_SCALE = 0.4f;
    public static final Companion Companion = new Companion(null);
    private final Context context;
    private Drawable defaultIcon;
    private final HoneySystemSource honeySystemSource;
    private Drawable icon;
    private int iconSize;
    private LiveIconSupplier.LiveIconKey liveIconKey;
    private String liveIconLastUpdatedTime;
    private final CoroutineScope scope;
    private final ShortcutDataSource shortcutDataSource;
    private final ShortcutKey shortcutKey;
    private final mm.d systemDefaultIcon$delegate;
    private final String tag;
    private final View view;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier$drawSmallIcon$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier$drawSmallIcon$1", f = "DeepShortcutIconSupplier.kt", i = {0}, l = {131}, m = "invokeSuspend", n = {ExternalMethodEvent.COMPONENT_NAME}, s = {"L$0"})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ Canvas $canvas;
        final /* synthetic */ ShortcutInfo $shortcutInfo;
        Object L$0;
        int label;
        final /* synthetic */ DeepShortcutIconSupplier this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(ShortcutInfo shortcutInfo, DeepShortcutIconSupplier deepShortcutIconSupplier, Canvas canvas, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$shortcutInfo = shortcutInfo;
            this.this$0 = deepShortcutIconSupplier;
            this.$canvas = canvas;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$shortcutInfo, this.this$0, this.$canvas, continuation);
        }

        /* JADX WARN: Code duplicated, block: B:23:0x00e2  */
        /* JADX WARN: Code duplicated, block: B:40:0x014e  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            ComponentName activity;
            Object appIconAndLabel;
            ComponentName componentName;
            LiveIconSupplier.Companion companion;
            ComponentKey componentKey;
            Drawable systemDefaultIcon;
            int i6;
            AppShortcutBadge appShortcutBadgeCreate;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i10 = this.label;
            n nVar = n.f17980a;
            if (i10 == 0) {
                uh.a.l0(obj);
                ShortcutInfo shortcutInfo = this.$shortcutInfo;
                activity = shortcutInfo != null ? shortcutInfo.getActivity() : null;
                if (activity == null) {
                    return nVar;
                }
                UserHandle userHandle = this.$shortcutInfo.getUserHandle();
                k.l(userHandle, "shortcutInfo.userHandle");
                ComponentKey componentKey2 = new ComponentKey(activity, userHandle);
                LiveIconSupplier.Companion companion2 = LiveIconSupplier.Companion;
                if (((Boolean) companion2.isAttachable().invoke(componentKey2)).booleanValue()) {
                    if (this.this$0.liveIconKey != null || this.this$0.view == null) {
                        companion = companion2;
                        componentKey = componentKey2;
                    } else {
                        this.this$0.liveIconKey = companion2.createKey(componentKey2);
                        LiveIconSupplier.LiveIconKey liveIconKey = this.this$0.liveIconKey;
                        if (liveIconKey != null) {
                            DeepShortcutIconSupplier deepShortcutIconSupplier = this.this$0;
                            componentKey = componentKey2;
                            companion = companion2;
                            companion.attach(new AppItem(-1, new MutableLiveData(null), new MutableLiveData(null), null, new MutableLiveData(Boxing.boxInt(0)), null, new MutableLiveData(null), null, null, null, null, null, null, componentKey, null, false, 0, 122792, null), deepShortcutIconSupplier.view);
                            String str = liveIconKey.getType().formatter().format(LocalDateTime.now());
                            k.l(str, "it.type.formatter().format(now)");
                            deepShortcutIconSupplier.liveIconLastUpdatedTime = str;
                        } else {
                            companion = companion2;
                            componentKey = componentKey2;
                        }
                    }
                    Bitmap icon = companion.getIcon(this.this$0.context, componentKey);
                    if (icon != null) {
                        Resources resources = this.this$0.context.getResources();
                        k.l(resources, "context.resources");
                        systemDefaultIcon = new BitmapDrawable(resources, icon);
                    } else {
                        systemDefaultIcon = this.this$0.getSystemDefaultIcon();
                    }
                } else {
                    IconSource iconSource = this.this$0.honeySystemSource.getIconSource();
                    this.L$0 = activity;
                    this.label = 1;
                    appIconAndLabel = iconSource.getAppIconAndLabel(componentKey2, false, this);
                    if (appIconAndLabel == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    componentName = activity;
                }
                i6 = (int) (this.this$0.iconSize * 0.4f);
                AppShortcutBadgeCreator appShortcutBadgeCreator = AppShortcutBadgeCreator.INSTANCE;
                Context context = this.this$0.context;
                UserHandle userHandle2 = this.$shortcutInfo.getUserHandle();
                k.l(userHandle2, "shortcutInfo.userHandle");
                appShortcutBadgeCreate = appShortcutBadgeCreator.create(context, new ComponentKey(activity, userHandle2));
                if (appShortcutBadgeCreate != null && i6 > 0) {
                    systemDefaultIcon = appShortcutBadgeCreate.get(systemDefaultIcon, i6);
                }
                float f10 = this.this$0.iconSize - i6;
                this.$canvas.translate(f10, f10);
                systemDefaultIcon.setBounds(0, 0, i6, i6);
                systemDefaultIcon.draw(this.$canvas);
                return nVar;
            }
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            componentName = (ComponentName) this.L$0;
            uh.a.l0(obj);
            appIconAndLabel = obj;
            IconAndLabel iconAndLabel = (IconAndLabel) appIconAndLabel;
            if (iconAndLabel != null) {
                DeepShortcutIconSupplier deepShortcutIconSupplier2 = this.this$0;
                Bitmap icon2 = iconAndLabel.getIcon();
                systemDefaultIcon = icon2 != null ? new BitmapDrawable(deepShortcutIconSupplier2.context.getResources(), BitmapExtensionKt.copyWithConfig(icon2, Bitmap.Config.ARGB_8888)) : deepShortcutIconSupplier2.getSystemDefaultIcon();
                if (systemDefaultIcon == null) {
                    systemDefaultIcon = this.this$0.getSystemDefaultIcon();
                }
            } else {
                systemDefaultIcon = this.this$0.getSystemDefaultIcon();
            }
            activity = componentName;
            i6 = (int) (this.this$0.iconSize * 0.4f);
            AppShortcutBadgeCreator appShortcutBadgeCreator2 = AppShortcutBadgeCreator.INSTANCE;
            Context context2 = this.this$0.context;
            UserHandle userHandle3 = this.$shortcutInfo.getUserHandle();
            k.l(userHandle3, "shortcutInfo.userHandle");
            appShortcutBadgeCreate = appShortcutBadgeCreator2.create(context2, new ComponentKey(activity, userHandle3));
            if (appShortcutBadgeCreate != null) {
                systemDefaultIcon = appShortcutBadgeCreate.get(systemDefaultIcon, i6);
            }
            float f11 = this.this$0.iconSize - i6;
            this.$canvas.translate(f11, f11);
            systemDefaultIcon.setBounds(0, 0, i6, i6);
            systemDefaultIcon.draw(this.$canvas);
            return nVar;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier$updateIcon$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.iconview.DeepShortcutIconSupplier$updateIcon$1", f = "DeepShortcutIconSupplier.kt", i = {1}, l = {79, 80}, m = "invokeSuspend", n = {"shortcutInfo"}, s = {"L$0"})
    public static final class C02661 extends SuspendLambda implements e {
        final /* synthetic */ IconItem $item;
        final /* synthetic */ boolean $updateCache;
        Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02661(boolean z2, IconItem iconItem, Continuation<? super C02661> continuation) {
            super(2, continuation);
            this.$updateCache = z2;
            this.$item = iconItem;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DeepShortcutIconSupplier.this.new C02661(this.$updateCache, this.$item, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            ShortcutInfo shortcutInfo;
            IconItem iconItem;
            MutableLiveData<Drawable> icon;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    shortcutInfo = (ShortcutInfo) this.L$0;
                    uh.a.l0(obj);
                }
                DeepShortcutIconSupplier deepShortcutIconSupplier = DeepShortcutIconSupplier.this;
                deepShortcutIconSupplier.icon = deepShortcutIconSupplier.createIcon(this.$updateCache, shortcutInfo, (Drawable) obj);
                iconItem = this.$item;
                if (iconItem != null && (icon = iconItem.getIcon()) != null) {
                    icon.postValue(DeepShortcutIconSupplier.this.icon);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            CoroutineDispatcher coroutineDispatcher = Dispatchers.getDefault();
            DeepShortcutIconSupplier$updateIcon$1$shortcutInfo$1 deepShortcutIconSupplier$updateIcon$1$shortcutInfo$1 = new DeepShortcutIconSupplier$updateIcon$1$shortcutInfo$1(DeepShortcutIconSupplier.this, null);
            this.label = 1;
            obj = BuildersKt.withContext(coroutineDispatcher, deepShortcutIconSupplier$updateIcon$1$shortcutInfo$1, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
            ShortcutInfo shortcutInfo2 = (ShortcutInfo) obj;
            CoroutineDispatcher coroutineDispatcher2 = Dispatchers.getDefault();
            DeepShortcutIconSupplier$updateIcon$1$baseIcon$1 deepShortcutIconSupplier$updateIcon$1$baseIcon$1 = new DeepShortcutIconSupplier$updateIcon$1$baseIcon$1(DeepShortcutIconSupplier.this, shortcutInfo2, null);
            this.L$0 = shortcutInfo2;
            this.label = 2;
            Object objWithContext = BuildersKt.withContext(coroutineDispatcher2, deepShortcutIconSupplier$updateIcon$1$baseIcon$1, this);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
            shortcutInfo = shortcutInfo2;
            obj = objWithContext;
            DeepShortcutIconSupplier deepShortcutIconSupplier2 = DeepShortcutIconSupplier.this;
            deepShortcutIconSupplier2.icon = deepShortcutIconSupplier2.createIcon(this.$updateCache, shortcutInfo, (Drawable) obj);
            iconItem = this.$item;
            if (iconItem != null) {
                icon.postValue(DeepShortcutIconSupplier.this.icon);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02661) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public DeepShortcutIconSupplier(Context context, ShortcutKey shortcutKey, int i6, ShortcutDataSource shortcutDataSource, HoneySystemSource honeySystemSource, CoroutineScope coroutineScope, Drawable drawable, View view) {
        k.m(context, "context");
        k.m(shortcutKey, "shortcutKey");
        k.m(shortcutDataSource, "shortcutDataSource");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(coroutineScope, "scope");
        this.context = context;
        this.shortcutKey = shortcutKey;
        this.iconSize = i6;
        this.shortcutDataSource = shortcutDataSource;
        this.honeySystemSource = honeySystemSource;
        this.scope = coroutineScope;
        this.defaultIcon = drawable;
        this.view = view;
        this.tag = "DeepShortcutIconSupplier";
        this.systemDefaultIcon$delegate = k.G(new DeepShortcutIconSupplier$systemDefaultIcon$2(this));
        this.liveIconLastUpdatedTime = "";
        ShortcutInfo shortcutInfo = getShortcutInfo();
        this.icon = createIcon(false, shortcutInfo, getBaseIcon(shortcutInfo));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Drawable createIcon(boolean z2, ShortcutInfo shortcutInfo, Drawable drawable) {
        int i6 = this.iconSize;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i6, i6, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawBaseIcon(canvas, drawable, z2);
        drawSmallIcon(canvas, shortcutInfo);
        return new BitmapDrawable(this.context.getResources(), bitmapCreateBitmap);
    }

    public static /* synthetic */ Drawable createIcon$default(DeepShortcutIconSupplier deepShortcutIconSupplier, boolean z2, ShortcutInfo shortcutInfo, Drawable drawable, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = false;
        }
        return deepShortcutIconSupplier.createIcon(z2, shortcutInfo, drawable);
    }

    private final void drawBaseIcon(Canvas canvas, Drawable drawable, boolean z2) {
        if (z2 && this.defaultIcon != null) {
            this.defaultIcon = drawable;
        }
        int i6 = this.iconSize;
        drawable.setBounds(0, 0, i6, i6);
        drawable.draw(canvas);
    }

    private final void drawSmallIcon(Canvas canvas, ShortcutInfo shortcutInfo) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, Dispatchers.getMain().getImmediate(), null, new AnonymousClass1(shortcutInfo, this, canvas, null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Drawable getBaseIcon(ShortcutInfo shortcutInfo) {
        Drawable drawable;
        if (shortcutInfo != null || (drawable = this.defaultIcon) == null) {
            return shortcutInfo != null ? new BitmapDrawable(this.context.getResources(), this.shortcutDataSource.getShortcutIcon(shortcutInfo)) : getSystemDefaultIcon();
        }
        return drawable == null ? getSystemDefaultIcon() : drawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final ShortcutInfo getShortcutInfo() {
        return this.shortcutDataSource.getShortcutInfo(this.shortcutKey);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final BitmapDrawable getSystemDefaultIcon() {
        return (BitmapDrawable) this.systemDefaultIcon$delegate.getValue();
    }

    public static /* synthetic */ Job updateIcon$default(DeepShortcutIconSupplier deepShortcutIconSupplier, boolean z2, IconItem iconItem, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            iconItem = null;
        }
        return deepShortcutIconSupplier.updateIcon(z2, iconItem);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void clear() {
        IconSupplier.DefaultImpls.clear(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Job updateIcon(boolean z2, IconItem iconItem) {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02661(z2, iconItem, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIconSize(int i6) {
        this.iconSize = i6;
        updateIcon();
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier, x0.h
    public Drawable get() {
        LiveIconSupplier.LiveIconKey liveIconKey = this.liveIconKey;
        if (liveIconKey != null) {
            String str = liveIconKey.getType().formatter().format(LocalDateTime.now());
            if (k.d(str, this.liveIconLastUpdatedTime)) {
                return this.icon;
            }
            ShortcutInfo shortcutInfo = getShortcutInfo();
            this.icon = createIcon(false, shortcutInfo, getBaseIcon(shortcutInfo));
            k.l(str, "currentDateTime");
            this.liveIconLastUpdatedTime = str;
            LogTagBuildersKt.info(this, "icon updated due to Live icon changed");
        }
        return this.icon;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon() {
        updateIcon$default(this, true, null, 2, null);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon(IconItem iconItem) {
        k.m(iconItem, ParserConstants.TAG_ITEM);
        updateIcon(true, iconItem);
    }

    public /* synthetic */ DeepShortcutIconSupplier(Context context, ShortcutKey shortcutKey, int i6, ShortcutDataSource shortcutDataSource, HoneySystemSource honeySystemSource, CoroutineScope coroutineScope, Drawable drawable, View view, int i10, f fVar) {
        this(context, shortcutKey, i6, shortcutDataSource, honeySystemSource, coroutineScope, (i10 & 64) != 0 ? null : drawable, (i10 & 128) != 0 ? null : view);
    }
}
