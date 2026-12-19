package com.honeyspace.ui.common.model;

import android.content.Context;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconAndLabel;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.jvm.internal.k;
import mm.n;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class IconItemDataCreator {
    private final BadgeDataSource badgeDataSource;
    private final Context context;
    private final HoneySystemSource honeySystemSource;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.IconItemDataCreator$createAppItem$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.IconItemDataCreator", f = "IconItemDataCreator.kt", i = {0, 0, 0, 0}, l = {43}, m = "createAppItem", n = {"this", "componentKey", "style", "id"}, s = {"L$0", "L$1", "L$2", "I$0"})
    public static final class AnonymousClass2 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return IconItemDataCreator.this.createAppItem(0, (ComponentKey) null, (IconStyle) null, false, (Continuation<? super AppItem>) this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.IconItemDataCreator$createFolderItem$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        public final void invoke(int i6) {
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke(((Number) obj).intValue());
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.IconItemDataCreator$createFolderItem$2, reason: invalid class name and case insensitive filesystem */
    public static final class C02722 extends k implements e {
        public static final C02722 INSTANCE = new C02722();

        public C02722() {
            super(2);
        }

        public final void invoke(int i6, IconItem iconItem) {
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke(((Number) obj).intValue(), (IconItem) obj2);
            return n.f17980a;
        }
    }

    @Inject
    public IconItemDataCreator(HoneySystemSource honeySystemSource, BadgeDataSource badgeDataSource, @ApplicationContext Context context) {
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(badgeDataSource, "badgeDataSource");
        gi.k.m(context, "context");
        this.honeySystemSource = honeySystemSource;
        this.badgeDataSource = badgeDataSource;
        this.context = context;
    }

    public static /* synthetic */ Object createAppItem$default(IconItemDataCreator iconItemDataCreator, int i6, String str, int i10, IconStyle iconStyle, Continuation continuation, int i11, Object obj) {
        if ((i11 & 8) != 0) {
            iconStyle = null;
        }
        return iconItemDataCreator.createAppItem(i6, str, i10, iconStyle, (Continuation<? super AppItem>) continuation);
    }

    public final Object createAppItem(int i6, String str, int i10, IconStyle iconStyle, Continuation<? super AppItem> continuation) {
        return createAppItem$default(this, i6, new ComponentKey(str, i10), iconStyle, false, (Continuation) continuation, 8, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x008c  */
    public final FolderItem createFolderItem(int i6, int i10, Drawable drawable, String str, IconStyle iconStyle, int i11, Map<IconItem, Integer> map, int i12, c cVar, e eVar) {
        boolean z2;
        gi.k.m(map, "children");
        gi.k.m(cVar, "labelChangedCallback");
        gi.k.m(eVar, "folderRemoveCallback");
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        ArrayList arrayList = new ArrayList(map.size());
        Iterator<Map.Entry<IconItem, Integer>> it = map.entrySet().iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getKey());
        }
        ArrayList<AppItem> arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof AppItem) {
                arrayList2.add(obj);
            }
        }
        int i13 = 0;
        for (AppItem appItem : arrayList2) {
            if (!linkedHashSet.contains(appItem.getComponent())) {
                IconState value = appItem.getIconState().getValue();
                if (value != null) {
                    z2 = value.isGrayOrDimState();
                }
                if (!z2) {
                    int i14 = this.badgeDataSource.get(appItem.getComponent());
                    appItem.getBadgeCount().postValue(Integer.valueOf(i14));
                    i13 += i14;
                    linkedHashSet.add(appItem.getComponent());
                }
            }
        }
        FolderItem folderItem = new FolderItem(i6, new MutableLiveData(Integer.valueOf(i10)), i11, new MutableLiveData(drawable), new MutableLiveData(str), null, new MutableLiveData(Integer.valueOf(i13)), null, new MutableLiveData(iconStyle), null, null, null, null, null, null, i12, map, null, null, 425632, null);
        folderItem.getFolderEvent().setLabelChanged(cVar);
        folderItem.getFolderEvent().setRemoveFolder(eVar);
        return folderItem;
    }

    public final PairAppsItem createPairItem(int i6, String str) {
        gi.k.m(str, "data");
        return new PairAppsItem(i6, null, null, null, null, null, null, null, null, null, null, null, null, str, 8190, null);
    }

    public static /* synthetic */ Object createAppItem$default(IconItemDataCreator iconItemDataCreator, int i6, ComponentKey componentKey, IconStyle iconStyle, boolean z2, Continuation continuation, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            iconStyle = null;
        }
        IconStyle iconStyle2 = iconStyle;
        if ((i10 & 8) != 0) {
            z2 = false;
        }
        return iconItemDataCreator.createAppItem(i6, componentKey, iconStyle2, z2, (Continuation<? super AppItem>) continuation);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object createAppItem(int i6, ComponentKey componentKey, IconStyle iconStyle, boolean z2, Continuation<? super AppItem> continuation) {
        AnonymousClass2 anonymousClass2;
        ComponentKey componentKey2;
        Object obj;
        IconStyle iconStyle2;
        int i10;
        IconItemDataCreator iconItemDataCreator = this;
        if (continuation instanceof AnonymousClass2) {
            anonymousClass2 = (AnonymousClass2) continuation;
            int i11 = anonymousClass2.label;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                anonymousClass2.label = i11 - Integer.MIN_VALUE;
            } else {
                anonymousClass2 = iconItemDataCreator.new AnonymousClass2(continuation);
            }
        } else {
            anonymousClass2 = iconItemDataCreator.new AnonymousClass2(continuation);
        }
        Object obj2 = anonymousClass2.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = anonymousClass2.label;
        if (i12 == 0) {
            uh.a.l0(obj2);
            IconSource iconSource = iconItemDataCreator.honeySystemSource.getIconSource();
            anonymousClass2.L$0 = iconItemDataCreator;
            anonymousClass2.L$1 = componentKey;
            anonymousClass2.L$2 = iconStyle;
            anonymousClass2.I$0 = i6;
            anonymousClass2.label = 1;
            Object appIconAndLabel = iconSource.getAppIconAndLabel(componentKey, false, z2, anonymousClass2);
            if (appIconAndLabel == coroutine_suspended) {
                return coroutine_suspended;
            }
            componentKey2 = componentKey;
            obj = appIconAndLabel;
            iconStyle2 = iconStyle;
            i10 = i6;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            int i13 = anonymousClass2.I$0;
            iconStyle2 = (IconStyle) anonymousClass2.L$2;
            ComponentKey componentKey3 = (ComponentKey) anonymousClass2.L$1;
            IconItemDataCreator iconItemDataCreator2 = (IconItemDataCreator) anonymousClass2.L$0;
            uh.a.l0(obj2);
            componentKey2 = componentKey3;
            i10 = i13;
            iconItemDataCreator = iconItemDataCreator2;
            obj = obj2;
        }
        IconAndLabel iconAndLabel = (IconAndLabel) obj;
        return new AppItem(i10, new MutableLiveData(new BitmapDrawable(iconItemDataCreator.context.getResources(), iconAndLabel != null ? iconAndLabel.getIcon() : null)), new MutableLiveData(iconAndLabel != null ? iconAndLabel.getLabel() : null), null, new MutableLiveData(Boxing.boxInt(iconItemDataCreator.badgeDataSource.get(componentKey2))), null, new MutableLiveData(iconStyle2), null, null, null, null, null, null, componentKey2, null, false, 0, 122792, null);
    }
}
