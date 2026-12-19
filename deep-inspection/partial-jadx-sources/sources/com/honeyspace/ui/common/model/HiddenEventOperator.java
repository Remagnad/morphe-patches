package com.honeyspace.ui.common.model;

import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class HiddenEventOperator<T> implements LogTag {
    private final AppItemCreator appItemCreator;
    private final CoverSyncHelper coverSyncHelper;
    private final HoneyDataSource honeyDataSource;
    private final HoneySpacePackageSource honeySpacePackageSource;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.HiddenEventOperator$handleUnHidden$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.HiddenEventOperator", f = "HiddenEventOperator.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0}, l = {128}, m = "handleUnHidden", n = {"this", SALogging.Constants.Detail.KEY_TYPE, "makeDomainItem", "hiddenItemData", "showItems", "updateKeys", "mainContainerId", "coverContainerId", "it"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$9"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;
        final /* synthetic */ HiddenEventOperator<T> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(HiddenEventOperator<T> hiddenEventOperator, Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
            this.this$0 = hiddenEventOperator;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return this.this$0.handleUnHidden(null, null, 0, null, null, this);
        }
    }

    @Inject
    public HiddenEventOperator(HoneyDataSource honeyDataSource, HoneySpacePackageSource honeySpacePackageSource, AppItemCreator appItemCreator, CoverSyncHelper coverSyncHelper) {
        k.m(honeyDataSource, "honeyDataSource");
        k.m(honeySpacePackageSource, "honeySpacePackageSource");
        k.m(appItemCreator, "appItemCreator");
        k.m(coverSyncHelper, "coverSyncHelper");
        this.honeyDataSource = honeyDataSource;
        this.honeySpacePackageSource = honeySpacePackageSource;
        this.appItemCreator = appItemCreator;
        this.coverSyncHelper = coverSyncHelper;
        this.tag = "HiddenEventOperator";
    }

    private final void clearPositionData(ItemData itemData) {
        MultiDisplayPosition multiDisplayPosition;
        ContainerType containerType = ContainerType.ITEM_GROUP;
        itemData.setContainerType(containerType);
        itemData.setContainerId(-1);
        itemData.setRank(-1);
        itemData.setPositionX(-1);
        itemData.setPositionY(-1);
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || (multiDisplayPosition = itemData.getMultiDisplayPosition()) == null) {
            return;
        }
        multiDisplayPosition.setContainerType(containerType);
        multiDisplayPosition.setContainerId(-1);
        multiDisplayPosition.setRank(-1);
        multiDisplayPosition.setPositionX(-1);
        multiDisplayPosition.setPositionY(-1);
    }

    public static /* synthetic */ void handleHidden$default(HiddenEventOperator hiddenEventOperator, int i6, HiddenType hiddenType, boolean z2, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            z2 = false;
        }
        hiddenEventOperator.handleHidden(i6, hiddenType, z2);
    }

    public static /* synthetic */ void handleHiddenByContainer$default(HiddenEventOperator hiddenEventOperator, String str, List list, HiddenType hiddenType, boolean z2, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            z2 = false;
        }
        hiddenEventOperator.handleHiddenByContainer(str, list, hiddenType, z2);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void handleHidden(int i6, HiddenType hiddenType, boolean z2) {
        k.m(hiddenType, SALogging.Constants.Detail.KEY_TYPE);
        ItemData honeyData = this.honeyDataSource.getHoneyData(i6);
        if (honeyData != null) {
            if (z2) {
                this.honeyDataSource.deleteItem(honeyData, "set hidden - " + hiddenType);
                return;
            }
            honeyData.setHidden(HiddenType.Companion.getType(honeyData.getHidden().getValue() | hiddenType.getValue()));
            clearPositionData(honeyData);
            LogTagBuildersKt.info(this, honeyData + " - add hidden flag(" + hiddenType + ") -> " + honeyData.getHidden());
            this.honeyDataSource.updateItem(honeyData);
            String component = honeyData.getComponent();
            if (component != null) {
                this.honeySpacePackageSource.updateHiddenItem(new ComponentKey(component, UserHandleWrapper.INSTANCE.getUserHandle(honeyData.getProfileId())));
            }
        }
    }

    public final void handleHiddenByContainer(String str, List<Integer> list, HiddenType hiddenType, boolean z2) {
        ItemData honeyData;
        k.m(str, "component");
        k.m(list, "containerIds");
        k.m(hiddenType, SALogging.Constants.Detail.KEY_TYPE);
        List<ItemData> allHoneyData = this.honeyDataSource.getAllHoneyData();
        ArrayList<ItemData> arrayList = new ArrayList();
        for (T t10 : allHoneyData) {
            if (k.d(((ItemData) t10).getComponent(), str)) {
                arrayList.add(t10);
            }
        }
        for (ItemData itemData : arrayList) {
            if (list.contains(Integer.valueOf(itemData.getContainerId()))) {
                handleHidden(itemData.getId(), hiddenType, z2);
            } else if (itemData.getContainerType() == ContainerType.FOLDER && (honeyData = this.honeyDataSource.getHoneyData(itemData.getContainerId())) != null && list.contains(Integer.valueOf(honeyData.getContainerId()))) {
                handleHidden(itemData.getId(), hiddenType, z2);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0243 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:104:0x0199 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:62:0x015a  */
    /* JADX WARN: Code duplicated, block: B:65:0x016f  */
    /* JADX WARN: Code duplicated, block: B:67:0x017d  */
    /* JADX WARN: Code duplicated, block: B:68:0x018f  */
    /* JADX WARN: Code duplicated, block: B:70:0x0196  */
    /* JADX WARN: Code duplicated, block: B:75:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:77:0x0207  */
    /* JADX WARN: Code duplicated, block: B:78:0x020a  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Code duplicated, block: B:81:0x021c  */
    /* JADX WARN: Code duplicated, block: B:85:0x022b  */
    /* JADX WARN: Code duplicated, block: B:86:0x022e  */
    /* JADX WARN: Code duplicated, block: B:92:0x028e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:93:0x028f  */
    /* JADX WARN: Code duplicated, block: B:95:0x02be A[LOOP:0: B:73:0x01b1->B:95:0x02be, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:97:0x02ee  */
    /* JADX WARN: Code duplicated, block: B:99:0x02d3 A[SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:72:0x01a0 -> B:73:0x01b1). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:93:0x028f -> B:94:0x02a4). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:62:0x015a
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object handleUnHidden(com.honeyspace.sdk.database.field.HiddenType r27, java.util.List<com.honeyspace.sdk.source.entity.ComponentKey> r28, int r29, um.a r30, um.c r31, kotlin.coroutines.Continuation<? super java.util.List<? extends T>> r32) {
        /*
            Method dump skipped, instruction units count: 756
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.model.HiddenEventOperator.handleUnHidden(com.honeyspace.sdk.database.field.HiddenType, java.util.List, int, um.a, um.c, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public final void updateHiddenItemContainer(ItemData itemData, boolean z2) {
        k.m(itemData, "itemData");
        if (!z2) {
            this.honeyDataSource.deleteItem(itemData, "remove hidden item during loading");
            return;
        }
        LogTagBuildersKt.info(this, "update hidden item container " + itemData);
        clearPositionData(itemData);
        this.honeyDataSource.updateItem(itemData);
    }
}
