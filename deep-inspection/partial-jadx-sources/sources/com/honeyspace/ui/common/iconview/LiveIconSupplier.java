package com.honeyspace.ui.common.iconview;

import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Looper;
import android.os.UserHandle;
import android.util.Log;
import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.IconBaseInfo;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import gi.k;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class LiveIconSupplier implements IconSupplier, LogTag {
    private static final long MINUTE_MILLIS = 60000;
    private static final long SECOND_MILLIS = 1000;
    private static final String TAG = "LiveIconSupplier";
    private static Job timer;
    private final AppItem appItem;
    private String lastUpdatedTime;
    private Drawable localIcon;
    private final String tag;
    private final Type type;
    private Job updateJob;
    private final IconView view;
    private final View.OnAttachStateChangeListener viewAttachedListener;
    public static final Companion Companion = new Companion(null);
    private static final Map<LiveIconKey, Icon> icons = new LinkedHashMap();
    private static final MutableStateFlow<LocalDateTime> updateEvent = StateFlowKt.MutableStateFlow(LocalDateTime.now());
    private static final um.c isAttachable = LiveIconSupplier$Companion$isAttachable$1.INSTANCE;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final Drawable getDecoratedIcon(Drawable drawable, Context context, ComponentKey componentKey) {
            Drawable drawable2;
            AppShortcutBadge appShortcutBadgeCreate = AppShortcutBadgeCreator.INSTANCE.create(context, componentKey);
            return (appShortcutBadgeCreate == null || (drawable2 = appShortcutBadgeCreate.get(drawable, IconBaseInfo.INSTANCE.getRequiredIconSize())) == null) ? drawable : drawable2;
        }

        private final Drawable getIconFromLauncherApps(Context context, ComponentKey componentKey) {
            if (k.d(Looper.getMainLooper().getThread(), Thread.currentThread())) {
                Log.w(LiveIconSupplier.TAG, "getIconFromLauncherApps should be called on none main thread");
            }
            Log.d(LiveIconSupplier.TAG, "getIconFromLauncherApps - " + componentKey);
            try {
                Drawable drawableSemGetBadgedIconForIconTray = ((LauncherApps) context.getSystemService(LauncherApps.class)).resolveActivity(new Intent("android.intent.action.MAIN").addCategory("android.intent.category.LAUNCHER").setComponent(componentKey.getComponentName()), componentKey.getUser()).semGetBadgedIconForIconTray(IconBaseInfo.INSTANCE.getIconDensity());
                if (drawableSemGetBadgedIconForIconTray != null) {
                    return getDecoratedIcon(drawableSemGetBadgedIconForIconTray, context, componentKey);
                }
                return null;
            } catch (RuntimeException unused) {
                return null;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final boolean updateIconsIfNeeded(Context context, Type type, String str, ComponentKey componentKey) {
            boolean z2;
            Drawable iconFromLauncherApps;
            Drawable iconFromLauncherApps2;
            synchronized (LiveIconSupplier.icons) {
                int requiredIconSize = IconBaseInfo.INSTANCE.getRequiredIconSize();
                LiveIconKey liveIconKey = new LiveIconKey(type, componentKey.getUser());
                String str2 = type.formatter().format(LocalDateTime.now());
                if (LiveIconSupplier.icons.containsKey(liveIconKey) || (iconFromLauncherApps2 = LiveIconSupplier.Companion.getIconFromLauncherApps(context, componentKey)) == null) {
                    z2 = false;
                } else {
                    Map map = LiveIconSupplier.icons;
                    Bitmap bitmapV0 = k9.a.v0(iconFromLauncherApps2, requiredIconSize, requiredIconSize, 4);
                    k.l(str2, "currentDateTime");
                    map.put(liveIconKey, new Icon(bitmapV0, str2));
                    z2 = true;
                }
                if (LiveIconSupplier.icons.get(liveIconKey) == null) {
                    return false;
                }
                Object obj = LiveIconSupplier.icons.get(liveIconKey);
                k.j(obj);
                Icon icon = (Icon) obj;
                if (!k.d(str2, icon.getUpdatedDateTime()) && (iconFromLauncherApps = LiveIconSupplier.Companion.getIconFromLauncherApps(context, componentKey)) != null) {
                    icon.setIcon(k9.a.v0(iconFromLauncherApps, requiredIconSize, requiredIconSize, 4));
                    k.l(str2, "currentDateTime");
                    icon.setUpdatedDateTime(str2);
                    z2 = true;
                }
                return k.d(str, str2) ? z2 : true;
            }
        }

        public final void attach(AppItem appItem, View view) {
            k.m(appItem, "app");
            k.m(view, "view");
            if ((view instanceof IconView) && ((Boolean) isAttachable().invoke(appItem.getComponent())).booleanValue()) {
                appItem.getSupplier().setValue(new LiveIconSupplier((IconView) view, appItem));
            }
        }

        public final void cancelTimer() {
            if (LiveIconSupplier.timer != null) {
                Job job = LiveIconSupplier.timer;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                } else {
                    k.Z("timer");
                    throw null;
                }
            }
        }

        public final void clearIconMap() {
            synchronized (LiveIconSupplier.icons) {
                LiveIconSupplier.icons.clear();
            }
        }

        public final LiveIconKey createKey(ComponentKey componentKey) {
            Type type;
            k.m(componentKey, "component");
            if (k.d(componentKey.getPackageName(), Type.PACKAGE_CLOCK)) {
                type = Type.CLOCK;
            } else {
                if (!k.d(componentKey.getPackageName(), Type.PACKAGE_CALENDAR)) {
                    return null;
                }
                type = Type.CALENDAR;
            }
            return new LiveIconKey(type, componentKey.getUser());
        }

        public final void createTimer() {
            if (LiveIconSupplier.timer != null) {
                Job job = LiveIconSupplier.timer;
                if (job == null) {
                    k.Z("timer");
                    throw null;
                }
                if (job.isActive()) {
                    Job job2 = LiveIconSupplier.timer;
                    if (job2 == null) {
                        k.Z("timer");
                        throw null;
                    }
                    Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                }
            }
            LiveIconSupplier.timer = BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getIO()), null, null, new LiveIconSupplier$Companion$createTimer$2(null), 3, null);
        }

        /* JADX WARN: Code duplicated, block: B:14:0x004a A[Catch: all -> 0x006a, TryCatch #0 {, blocks: (B:4:0x000f, B:6:0x0018, B:8:0x0032, B:10:0x003e, B:12:0x0044, B:15:0x0056, B:17:0x0062, B:14:0x004a), top: B:25:0x000f }] */
        public final Bitmap getIcon(Context context, ComponentKey componentKey) {
            k.m(context, "context");
            k.m(componentKey, "component");
            synchronized (LiveIconSupplier.icons) {
                Companion companion = LiveIconSupplier.Companion;
                LiveIconKey liveIconKeyCreateKey = companion.createKey(componentKey);
                if (liveIconKeyCreateKey != null) {
                    String str = liveIconKeyCreateKey.getType().formatter().format(LocalDateTime.now());
                    if (LiveIconSupplier.icons.get(liveIconKeyCreateKey) == null) {
                        Type type = liveIconKeyCreateKey.getType();
                        k.l(str, "currentDateTime");
                        companion.updateIconsIfNeeded(context, type, str, componentKey);
                    } else {
                        Icon icon = (Icon) LiveIconSupplier.icons.get(liveIconKeyCreateKey);
                        if (!k.d(icon != null ? icon.getUpdatedDateTime() : null, str)) {
                            Type type2 = liveIconKeyCreateKey.getType();
                            k.l(str, "currentDateTime");
                            companion.updateIconsIfNeeded(context, type2, str, componentKey);
                        }
                    }
                    Icon icon2 = (Icon) LiveIconSupplier.icons.get(liveIconKeyCreateKey);
                    if (icon2 != null) {
                        return icon2.getIcon();
                    }
                }
                return null;
            }
        }

        public final um.c isAttachable() {
            return LiveIconSupplier.isAttachable;
        }
    }

    public static final class Icon {
        private Bitmap icon;
        private String updatedDateTime;

        public Icon(Bitmap bitmap, String str) {
            k.m(bitmap, ParserConstants.ATTR_ICON);
            k.m(str, "updatedDateTime");
            this.icon = bitmap;
            this.updatedDateTime = str;
        }

        public static /* synthetic */ Icon copy$default(Icon icon, Bitmap bitmap, String str, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                bitmap = icon.icon;
            }
            if ((i6 & 2) != 0) {
                str = icon.updatedDateTime;
            }
            return icon.copy(bitmap, str);
        }

        public final Bitmap component1() {
            return this.icon;
        }

        public final String component2() {
            return this.updatedDateTime;
        }

        public final Icon copy(Bitmap bitmap, String str) {
            k.m(bitmap, ParserConstants.ATTR_ICON);
            k.m(str, "updatedDateTime");
            return new Icon(bitmap, str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Icon)) {
                return false;
            }
            Icon icon = (Icon) obj;
            return k.d(this.icon, icon.icon) && k.d(this.updatedDateTime, icon.updatedDateTime);
        }

        public final Bitmap getIcon() {
            return this.icon;
        }

        public final String getUpdatedDateTime() {
            return this.updatedDateTime;
        }

        public int hashCode() {
            return this.updatedDateTime.hashCode() + (this.icon.hashCode() * 31);
        }

        public final void setIcon(Bitmap bitmap) {
            k.m(bitmap, "<set-?>");
            this.icon = bitmap;
        }

        public final void setUpdatedDateTime(String str) {
            k.m(str, "<set-?>");
            this.updatedDateTime = str;
        }

        public String toString() {
            return "Icon(icon=" + this.icon + ", updatedDateTime=" + this.updatedDateTime + ")";
        }
    }

    public static final class LiveIconKey {
        private final Type type;
        private final UserHandle userHandle;

        public LiveIconKey(Type type, UserHandle userHandle) {
            k.m(type, SALogging.Constants.Detail.KEY_TYPE);
            k.m(userHandle, "userHandle");
            this.type = type;
            this.userHandle = userHandle;
        }

        public static /* synthetic */ LiveIconKey copy$default(LiveIconKey liveIconKey, Type type, UserHandle userHandle, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                type = liveIconKey.type;
            }
            if ((i6 & 2) != 0) {
                userHandle = liveIconKey.userHandle;
            }
            return liveIconKey.copy(type, userHandle);
        }

        public final Type component1() {
            return this.type;
        }

        public final UserHandle component2() {
            return this.userHandle;
        }

        public final LiveIconKey copy(Type type, UserHandle userHandle) {
            k.m(type, SALogging.Constants.Detail.KEY_TYPE);
            k.m(userHandle, "userHandle");
            return new LiveIconKey(type, userHandle);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof LiveIconKey)) {
                return false;
            }
            LiveIconKey liveIconKey = (LiveIconKey) obj;
            return this.type == liveIconKey.type && k.d(this.userHandle, liveIconKey.userHandle);
        }

        public final Type getType() {
            return this.type;
        }

        public final UserHandle getUserHandle() {
            return this.userHandle;
        }

        public int hashCode() {
            return this.userHandle.hashCode() + (this.type.hashCode() * 31);
        }

        public String toString() {
            return "LiveIconKey(type=" + this.type + ", userHandle=" + this.userHandle + ")";
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class Type {
        public static final String PACKAGE_CALENDAR = "com.samsung.android.calendar";
        public static final String PACKAGE_CLOCK = "com.sec.android.app.clockpackage";
        public static final Type NONE = new NONE("NONE", 0);
        public static final Type CLOCK = new CLOCK("CLOCK", 1);
        public static final Type CALENDAR = new CALENDAR("CALENDAR", 2);
        private static final /* synthetic */ Type[] $VALUES = $values();
        public static final Companion Companion = new Companion(null);
        private static final DateTimeFormatter timeFormatter = DateTimeFormatter.ofPattern("HH:mm");
        private static final DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd");

        public static final class CALENDAR extends Type {
            public CALENDAR(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.LiveIconSupplier.Type
            public DateTimeFormatter formatter() {
                DateTimeFormatter dateTimeFormatter = Type.dateFormatter;
                k.l(dateTimeFormatter, "dateFormatter");
                return dateTimeFormatter;
            }

            @Override // com.honeyspace.ui.common.iconview.LiveIconSupplier.Type
            public String packageName() {
                return Type.PACKAGE_CALENDAR;
            }
        }

        public static final class CLOCK extends Type {
            public CLOCK(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.LiveIconSupplier.Type
            public DateTimeFormatter formatter() {
                DateTimeFormatter dateTimeFormatter = Type.timeFormatter;
                k.l(dateTimeFormatter, "timeFormatter");
                return dateTimeFormatter;
            }

            @Override // com.honeyspace.ui.common.iconview.LiveIconSupplier.Type
            public String packageName() {
                return Type.PACKAGE_CLOCK;
            }
        }

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(f fVar) {
                this();
            }
        }

        public static final class NONE extends Type {
            public NONE(String str, int i6) {
                super(str, i6, null);
            }

            @Override // com.honeyspace.ui.common.iconview.LiveIconSupplier.Type
            public DateTimeFormatter formatter() {
                DateTimeFormatter dateTimeFormatter = Type.timeFormatter;
                k.l(dateTimeFormatter, "timeFormatter");
                return dateTimeFormatter;
            }

            @Override // com.honeyspace.ui.common.iconview.LiveIconSupplier.Type
            public String packageName() {
                return "";
            }
        }

        private static final /* synthetic */ Type[] $values() {
            return new Type[]{NONE, CLOCK, CALENDAR};
        }

        public /* synthetic */ Type(String str, int i6, f fVar) {
            this(str, i6);
        }

        public static Type valueOf(String str) {
            return (Type) Enum.valueOf(Type.class, str);
        }

        public static Type[] values() {
            return (Type[]) $VALUES.clone();
        }

        public abstract DateTimeFormatter formatter();

        public abstract String packageName();

        private Type(String str, int i6) {
            super(str, i6);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.iconview.LiveIconSupplier$get$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.iconview.LiveIconSupplier$get$1", f = "LiveIconSupplier.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02671 extends SuspendLambda implements e {
        int label;

        public C02671(Continuation<? super C02671> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LiveIconSupplier.this.new C02671(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            LiveIconSupplier liveIconSupplier = LiveIconSupplier.this;
            liveIconSupplier.updateIcon(liveIconSupplier.view);
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02671) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public LiveIconSupplier(IconView iconView, AppItem appItem) {
        k.m(iconView, "view");
        k.m(appItem, "appItem");
        this.view = iconView;
        this.appItem = appItem;
        this.tag = TAG;
        this.lastUpdatedTime = "";
        this.type = k.d(appItem.getComponent().getPackageName(), Type.PACKAGE_CLOCK) ? Type.CLOCK : k.d(appItem.getComponent().getPackageName(), Type.PACKAGE_CALENDAR) ? Type.CALENDAR : Type.NONE;
        View.OnAttachStateChangeListener onAttachStateChangeListener = new View.OnAttachStateChangeListener() { // from class: com.honeyspace.ui.common.iconview.LiveIconSupplier.1
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                k.m(view, "view");
                LiveIconSupplier.this.updateJob = FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(LiveIconSupplier.updateEvent, new LiveIconSupplier$1$onViewAttachedToWindow$1(LiveIconSupplier.this, view, this, null)), Dispatchers.getIO()), ViewExtensionKt.getViewScope(view));
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                k.m(view, "view");
                Job job = LiveIconSupplier.this.updateJob;
                if (job != null) {
                    Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                }
                LiveIconSupplier.this.updateJob = null;
            }
        };
        this.viewAttachedListener = onAttachStateChangeListener;
        iconView.addOnAttachStateChangeListener(onAttachStateChangeListener);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void clear() {
        LogTagBuildersKt.info(this, "clear");
        Job job = this.updateJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.updateJob = null;
        this.view.removeOnAttachStateChangeListener(this.viewAttachedListener);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon(IconItem iconItem) {
        IconSupplier.DefaultImpls.updateIcon(this, iconItem);
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIconSize(int i6) {
        IconSupplier.DefaultImpls.updateIconSize(this, i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateIcon(View view) {
        Companion companion = Companion;
        Context applicationContext = view.getContext().getApplicationContext();
        k.l(applicationContext, "view.context.applicationContext");
        boolean zUpdateIconsIfNeeded = companion.updateIconsIfNeeded(applicationContext, this.type, this.lastUpdatedTime, this.appItem.getComponent());
        Icon icon = icons.get(new LiveIconKey(this.type, this.appItem.getComponent().getUser()));
        if (icon != null) {
            this.lastUpdatedTime = icon.getUpdatedDateTime();
            this.localIcon = new BitmapDrawable(view.getContext().getResources(), icon.getIcon());
            this.appItem.getIcon().postValue(this.localIcon);
            LogTagBuildersKt.info(this, "updateIcon - " + this.appItem.getId() + ", " + this.type + ", " + zUpdateIconsIfNeeded + " - " + this.lastUpdatedTime + ", " + hashCode());
        }
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier, x0.h
    public Drawable get() {
        if (this.type == Type.NONE || this.appItem.getIconState().getValue() != IconState.NONE) {
            return null;
        }
        if (!k.d(this.lastUpdatedTime, this.type.formatter().format(LocalDateTime.now())) || this.localIcon == null) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this.view), Dispatchers.getDefault(), null, new C02671(null), 2, null);
        }
        return this.localIcon;
    }

    @Override // com.honeyspace.ui.common.iconview.IconSupplier
    public void updateIcon() {
        this.localIcon = null;
    }
}
