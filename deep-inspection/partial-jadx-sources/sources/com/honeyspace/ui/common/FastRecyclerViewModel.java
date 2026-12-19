package com.honeyspace.ui.common;

import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import gi.k;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public class FastRecyclerViewModel extends ViewModel implements LogTag {
    private MutableStateFlow<Integer> _currentPage;
    private final MutableStateFlow<Integer> _defaultRank;
    private MutableStateFlow<mm.f> _emptyPage;
    private final MutableStateFlow<Integer> _indicatorA11y;
    private final MutableStateFlow<Float> _indicatorAlpha;
    private final MutableStateFlow<Boolean> _isPreview;
    private final MutableStateFlow<Boolean> _loading;
    private final MutableLiveData<PageMoveInfo> _movePage;
    private MutableStateFlow<Integer> _nextPage;
    private MutableStateFlow<Integer> _pageCount;
    private final MutableStateFlow<Boolean> _showMinusOnePage;
    private final MutableStateFlow<Integer> _state;
    private StateFlow<Integer> currentPage;
    private int currentPageForSync;
    private StateFlow<Integer> defaultRank;
    private StateFlow<mm.f> emptyPage;
    private final HoneyScreenManager honeyScreenManager;
    private StateFlow<Integer> indicatorA11y;
    private StateFlow<Float> indicatorAlpha;
    private StateFlow<Boolean> isPreview;
    private StateFlow<Boolean> loading;
    private final LiveData<PageMoveInfo> movePage;
    private StateFlow<Integer> nextPage;
    private StateFlow<Integer> pageCount;
    private int pageSnapAnimationDuration;
    private StateFlow<Boolean> showMinusOnePage;
    private final StateFlow<Integer> state;
    private final String tag;
    private final mm.d updateCoverSetting$delegate;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerViewModel$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.FastRecyclerViewModel$2", f = "FastRecyclerViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements um.e {
        /* synthetic */ int I$0;
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = FastRecyclerViewModel.this.new AnonymousClass2(continuation);
            anonymousClass2.I$0 = ((Number) obj).intValue();
            return anonymousClass2;
        }

        public final Object invoke(int i6, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(Integer.valueOf(i6), continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            int i6 = this.I$0;
            LogTagBuildersKt.info(FastRecyclerViewModel.this, "updateDefaultHomePage " + i6);
            FastRecyclerViewModel.this._defaultRank.setValue(Boxing.boxInt(i6));
            return n.f17980a;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).intValue(), (Continuation<? super n>) obj2);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerViewModel$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.FastRecyclerViewModel$4", f = "FastRecyclerViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements um.e {
        /* synthetic */ int I$0;
        int label;

        public AnonymousClass4(Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = FastRecyclerViewModel.this.new AnonymousClass4(continuation);
            anonymousClass4.I$0 = ((Number) obj).intValue();
            return anonymousClass4;
        }

        public final Object invoke(int i6, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(Integer.valueOf(i6), continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            int i6 = this.I$0;
            LogTagBuildersKt.info(FastRecyclerViewModel.this, "updateDefaultHomePage for sync " + i6);
            FastRecyclerViewModel.this._defaultRank.setValue(Boxing.boxInt(i6));
            return n.f17980a;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).intValue(), (Continuation<? super n>) obj2);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerViewModel$5, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.FastRecyclerViewModel$5", f = "FastRecyclerViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass5 extends SuspendLambda implements um.e {
        final /* synthetic */ CoverSyncHelper $coverSyncHelper;
        /* synthetic */ int I$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass5(CoverSyncHelper coverSyncHelper, Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
            this.$coverSyncHelper = coverSyncHelper;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass5 anonymousClass5 = FastRecyclerViewModel.this.new AnonymousClass5(this.$coverSyncHelper, continuation);
            anonymousClass5.I$0 = ((Number) obj).intValue();
            return anonymousClass5;
        }

        public final Object invoke(int i6, Continuation<? super n> continuation) {
            return ((AnonymousClass5) create(Integer.valueOf(i6), continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            int i6 = this.I$0;
            FastRecyclerViewModel fastRecyclerViewModel = FastRecyclerViewModel.this;
            fastRecyclerViewModel.currentPageForSync = (this.$coverSyncHelper.isCoverSyncedDisplay(fastRecyclerViewModel.isPreview().getValue().booleanValue()) ? 1 : 0) + i6;
            FastRecyclerViewModel fastRecyclerViewModel2 = FastRecyclerViewModel.this;
            LogTagBuildersKt.info(fastRecyclerViewModel2, "updateCurrentPage: " + i6 + ", forSync = " + fastRecyclerViewModel2.currentPageForSync);
            return n.f17980a;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Number) obj).intValue(), (Continuation<? super n>) obj2);
        }
    }

    @Inject
    public FastRecyclerViewModel(PreferenceDataSource preferenceDataSource, DeviceStatusSource deviceStatusSource, CoverSyncHelper coverSyncHelper, HoneyScreenManager honeyScreenManager, CoroutineScope coroutineScope) {
        Flow flowOnEach;
        k.m(preferenceDataSource, "preference");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(honeyScreenManager, "honeyScreenManager");
        this.honeyScreenManager = honeyScreenManager;
        this.tag = "FastRecyclerViewModel";
        int i6 = 0;
        MutableStateFlow<Integer> MutableStateFlow = StateFlowKt.MutableStateFlow(0);
        this._currentPage = MutableStateFlow;
        this.currentPage = MutableStateFlow;
        MutableStateFlow<Integer> MutableStateFlow2 = StateFlowKt.MutableStateFlow(0);
        this._nextPage = MutableStateFlow2;
        this.nextPage = MutableStateFlow2;
        MutableStateFlow<Integer> MutableStateFlow3 = StateFlowKt.MutableStateFlow(0);
        this._pageCount = MutableStateFlow3;
        this.pageCount = MutableStateFlow3;
        Boolean bool = Boolean.FALSE;
        MutableStateFlow<mm.f> MutableStateFlow4 = StateFlowKt.MutableStateFlow(new mm.f(bool, bool));
        this._emptyPage = MutableStateFlow4;
        this.emptyPage = MutableStateFlow4;
        MutableLiveData<PageMoveInfo> mutableLiveData = new MutableLiveData<>(new PageMoveInfo(i6, i6, 2, null));
        this._movePage = mutableLiveData;
        this.movePage = mutableLiveData;
        MutableStateFlow<Integer> MutableStateFlow5 = StateFlowKt.MutableStateFlow(-1);
        this._state = MutableStateFlow5;
        this.state = MutableStateFlow5;
        MutableStateFlow<Integer> MutableStateFlow6 = StateFlowKt.MutableStateFlow(-1);
        this._defaultRank = MutableStateFlow6;
        this.defaultRank = MutableStateFlow6;
        MutableStateFlow<Boolean> MutableStateFlow7 = StateFlowKt.MutableStateFlow(Boolean.TRUE);
        this._loading = MutableStateFlow7;
        this.loading = MutableStateFlow7;
        MutableStateFlow<Boolean> MutableStateFlow8 = StateFlowKt.MutableStateFlow(bool);
        this._showMinusOnePage = MutableStateFlow8;
        this.showMinusOnePage = MutableStateFlow8;
        MutableStateFlow<Float> MutableStateFlow9 = StateFlowKt.MutableStateFlow(Float.valueOf(1.0f));
        this._indicatorAlpha = MutableStateFlow9;
        this.indicatorAlpha = MutableStateFlow9;
        MutableStateFlow<Integer> MutableStateFlow10 = StateFlowKt.MutableStateFlow(0);
        this._indicatorA11y = MutableStateFlow10;
        this.indicatorA11y = MutableStateFlow10;
        MutableStateFlow<Boolean> MutableStateFlow11 = StateFlowKt.MutableStateFlow(bool);
        this._isPreview = MutableStateFlow11;
        this.isPreview = MutableStateFlow11;
        this.updateCoverSetting$delegate = k.G(new FastRecyclerViewModel$updateCoverSetting$2(deviceStatusSource, this, coverSyncHelper));
        coroutineScope = coroutineScope == null ? ViewModelKt.getViewModelScope(this) : coroutineScope;
        final StateFlow<Integer> defaultHomePage = preferenceDataSource.getDefaultHomePage();
        FlowKt.launchIn(FlowKt.onEach(new Flow<Integer>() { // from class: com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filterNot$1

            /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filterNot$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements FlowCollector {
                final /* synthetic */ FlowCollector $this_unsafeFlow;
                final /* synthetic */ FastRecyclerViewModel this$0;

                /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filterNot$1$2$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filterNot$1$2", f = "FastRecyclerViewModel.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                public static final class AnonymousClass1 extends ContinuationImpl {
                    Object L$0;
                    Object L$1;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(Continuation continuation) {
                        super(continuation);
                    }

                    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                    public final Object invokeSuspend(Object obj) {
                        this.result = obj;
                        this.label |= Integer.MIN_VALUE;
                        return AnonymousClass2.this.emit(null, this);
                    }
                }

                public AnonymousClass2(FlowCollector flowCollector, FastRecyclerViewModel fastRecyclerViewModel) {
                    this.$this_unsafeFlow = flowCollector;
                    this.this$0 = fastRecyclerViewModel;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                @Override // kotlinx.coroutines.flow.FlowCollector
                public final Object emit(Object obj, Continuation continuation) {
                    AnonymousClass1 anonymousClass1;
                    if (continuation instanceof AnonymousClass1) {
                        anonymousClass1 = (AnonymousClass1) continuation;
                        int i6 = anonymousClass1.label;
                        if ((i6 & Integer.MIN_VALUE) != 0) {
                            anonymousClass1.label = i6 - Integer.MIN_VALUE;
                        } else {
                            anonymousClass1 = new AnonymousClass1(continuation);
                        }
                    } else {
                        anonymousClass1 = new AnonymousClass1(continuation);
                    }
                    Object obj2 = anonymousClass1.result;
                    Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                    int i10 = anonymousClass1.label;
                    if (i10 == 0) {
                        uh.a.l0(obj2);
                        FlowCollector flowCollector = this.$this_unsafeFlow;
                        ((Number) obj).intValue();
                        if (!this.this$0.getUpdateCoverSetting()) {
                            anonymousClass1.label = 1;
                            if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    } else {
                        if (i10 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj2);
                    }
                    return n.f17980a;
                }
            }

            @Override // kotlinx.coroutines.flow.Flow
            public Object collect(FlowCollector<? super Integer> flowCollector, Continuation continuation) {
                Object objCollect = defaultHomePage.collect(new AnonymousClass2(flowCollector, this), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
            }
        }, new AnonymousClass2(null)), coroutineScope);
        final StateFlow<Integer> defaultCoverHomePage = preferenceDataSource.getDefaultCoverHomePage();
        if (defaultCoverHomePage != null && (flowOnEach = FlowKt.onEach(new Flow<Integer>() { // from class: com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filter$1

            /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filter$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements FlowCollector {
                final /* synthetic */ FlowCollector $this_unsafeFlow;
                final /* synthetic */ FastRecyclerViewModel this$0;

                /* JADX INFO: renamed from: com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filter$1$2$1, reason: invalid class name */
                @DebugMetadata(c = "com.honeyspace.ui.common.FastRecyclerViewModel$special$$inlined$filter$1$2", f = "FastRecyclerViewModel.kt", i = {}, l = {223}, m = "emit", n = {}, s = {})
                public static final class AnonymousClass1 extends ContinuationImpl {
                    Object L$0;
                    Object L$1;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(Continuation continuation) {
                        super(continuation);
                    }

                    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                    public final Object invokeSuspend(Object obj) {
                        this.result = obj;
                        this.label |= Integer.MIN_VALUE;
                        return AnonymousClass2.this.emit(null, this);
                    }
                }

                public AnonymousClass2(FlowCollector flowCollector, FastRecyclerViewModel fastRecyclerViewModel) {
                    this.$this_unsafeFlow = flowCollector;
                    this.this$0 = fastRecyclerViewModel;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                @Override // kotlinx.coroutines.flow.FlowCollector
                public final Object emit(Object obj, Continuation continuation) {
                    AnonymousClass1 anonymousClass1;
                    if (continuation instanceof AnonymousClass1) {
                        anonymousClass1 = (AnonymousClass1) continuation;
                        int i6 = anonymousClass1.label;
                        if ((i6 & Integer.MIN_VALUE) != 0) {
                            anonymousClass1.label = i6 - Integer.MIN_VALUE;
                        } else {
                            anonymousClass1 = new AnonymousClass1(continuation);
                        }
                    } else {
                        anonymousClass1 = new AnonymousClass1(continuation);
                    }
                    Object obj2 = anonymousClass1.result;
                    Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                    int i10 = anonymousClass1.label;
                    if (i10 == 0) {
                        uh.a.l0(obj2);
                        FlowCollector flowCollector = this.$this_unsafeFlow;
                        ((Number) obj).intValue();
                        if (this.this$0.getUpdateCoverSetting()) {
                            anonymousClass1.label = 1;
                            if (flowCollector.emit(obj, anonymousClass1) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    } else {
                        if (i10 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        uh.a.l0(obj2);
                    }
                    return n.f17980a;
                }
            }

            @Override // kotlinx.coroutines.flow.Flow
            public Object collect(FlowCollector<? super Integer> flowCollector, Continuation continuation) {
                Object objCollect = defaultCoverHomePage.collect(new AnonymousClass2(flowCollector, this), continuation);
                return objCollect == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCollect : n.f17980a;
            }
        }, new AnonymousClass4(null))) != null) {
            FlowKt.launchIn(flowOnEach, coroutineScope);
        }
        FlowKt.launchIn(FlowKt.onEach(this.currentPage, new AnonymousClass5(coverSyncHelper, null)), coroutineScope);
        LogTagBuildersKt.info(this, "created()");
    }

    public static /* synthetic */ void moveToPage$default(FastRecyclerViewModel fastRecyclerViewModel, int i6, int i10, int i11, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: moveToPage");
        }
        if ((i11 & 2) != 0) {
            i10 = fastRecyclerViewModel.pageSnapAnimationDuration;
        }
        fastRecyclerViewModel.moveToPage(i6, i10);
    }

    public final void clearAppTransition() {
        LogTagBuildersKt.info(this, "clearAppTransition in frvModel");
        this.honeyScreenManager.clearAppTransition();
    }

    public final StateFlow<Integer> getCurrentPage() {
        return this.currentPage;
    }

    public final StateFlow<Integer> getDefaultRank() {
        return this.defaultRank;
    }

    public final StateFlow<mm.f> getEmptyPage() {
        return this.emptyPage;
    }

    public final StateFlow<Integer> getIndicatorA11y() {
        return this.indicatorA11y;
    }

    public final StateFlow<Float> getIndicatorAlpha() {
        return this.indicatorAlpha;
    }

    public final StateFlow<Boolean> getLoading() {
        return this.loading;
    }

    public final LiveData<PageMoveInfo> getMovePage() {
        return this.movePage;
    }

    public final StateFlow<Integer> getNextPage() {
        return this.nextPage;
    }

    public final StateFlow<Integer> getPageCount() {
        return this.pageCount;
    }

    public final an.c getPageRangeCenterOnScreen() {
        return new an.c(this.currentPage.getValue().intValue(), this.currentPageForSync);
    }

    public final int getPageSnapAnimationDuration() {
        return this.pageSnapAnimationDuration;
    }

    public final StateFlow<Boolean> getShowMinusOnePage() {
        return this.showMinusOnePage;
    }

    public final StateFlow<Integer> getState() {
        return this.state;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean getUpdateCoverSetting() {
        return ((Boolean) this.updateCoverSetting$delegate.getValue()).booleanValue();
    }

    public final boolean isPageCenterOnScreen(int i6) {
        return getPageRangeCenterOnScreen().v(i6);
    }

    public final StateFlow<Boolean> isPreview() {
        return this.isPreview;
    }

    public final void loadComplete() {
        this._loading.setValue(Boolean.FALSE);
    }

    public final void moveToPage(int i6, int i10) {
        LogTagBuildersKt.info(this, "moveToPage " + i6);
        this._movePage.setValue(new PageMoveInfo(i6, i10));
    }

    public final void moveToPageImmediately(int i6) {
        LogTagBuildersKt.info(this, "moveToPageImmediately " + i6);
        this._movePage.setValue(new PageMoveInfo(i6, 0, 2, null));
    }

    public final void setCurrentPage(StateFlow<Integer> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.currentPage = stateFlow;
    }

    public final void setDefaultRank(StateFlow<Integer> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.defaultRank = stateFlow;
    }

    public final void setEmptyPage(StateFlow<mm.f> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.emptyPage = stateFlow;
    }

    public final void setIndicatorA11y(StateFlow<Integer> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.indicatorA11y = stateFlow;
    }

    public final void setIndicatorAlpha(StateFlow<Float> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.indicatorAlpha = stateFlow;
    }

    public final void setLoading(StateFlow<Boolean> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.loading = stateFlow;
    }

    public final void setNextPage(StateFlow<Integer> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.nextPage = stateFlow;
    }

    public final void setPageCount(StateFlow<Integer> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.pageCount = stateFlow;
    }

    public final void setPageSnapAnimationDuration(int i6) {
        this.pageSnapAnimationDuration = i6;
    }

    public final void setPreview(StateFlow<Boolean> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.isPreview = stateFlow;
    }

    public final void setShowMinusOnePage(StateFlow<Boolean> stateFlow) {
        k.m(stateFlow, "<set-?>");
        this.showMinusOnePage = stateFlow;
    }

    public final void setState(int i6) {
        LogTagBuildersKt.info(this, "setState " + i6);
        this._state.setValue(Integer.valueOf(i6));
    }

    public void updateCurrentPage(int i6) {
        if (this._currentPage.getValue().intValue() == i6) {
            return;
        }
        LogTagBuildersKt.info(this, "updateCurrentPage " + i6);
        this._currentPage.setValue(Integer.valueOf(i6));
    }

    public final void updateEmptyPage(boolean z2, boolean z3) {
        if (((Boolean) this._emptyPage.getValue().f17966e).booleanValue() == z2) {
            return;
        }
        this._emptyPage.setValue(new mm.f(Boolean.valueOf(z2), Boolean.valueOf(z3)));
    }

    public final void updateIndicatorAccessibility(int i6) {
        this._indicatorA11y.setValue(Integer.valueOf(i6));
    }

    public final void updateIndicatorAlpha(float f10) {
        this._indicatorAlpha.setValue(Float.valueOf(f10));
    }

    public final void updateMinusOnePage(boolean z2) {
        this._showMinusOnePage.setValue(Boolean.valueOf(z2));
    }

    public final void updateNextPage(int i6) {
        LogTagBuildersKt.info(this, "updateNextPage " + i6);
        this._nextPage.setValue(Integer.valueOf(i6));
    }

    public final void updatePageCount(int i6) {
        LogTagBuildersKt.info(this, "updatePageCount " + i6);
        this._pageCount.setValue(Integer.valueOf(i6));
    }

    public final void setPreview(boolean z2) {
        this._isPreview.setValue(Boolean.valueOf(z2));
    }

    public static final class PageMoveInfo {
        private final int animationDuration;
        private final int pageRank;

        public PageMoveInfo(int i6, int i10) {
            this.pageRank = i6;
            this.animationDuration = i10;
        }

        public static /* synthetic */ PageMoveInfo copy$default(PageMoveInfo pageMoveInfo, int i6, int i10, int i11, Object obj) {
            if ((i11 & 1) != 0) {
                i6 = pageMoveInfo.pageRank;
            }
            if ((i11 & 2) != 0) {
                i10 = pageMoveInfo.animationDuration;
            }
            return pageMoveInfo.copy(i6, i10);
        }

        public final int component1() {
            return this.pageRank;
        }

        public final int component2() {
            return this.animationDuration;
        }

        public final PageMoveInfo copy(int i6, int i10) {
            return new PageMoveInfo(i6, i10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof PageMoveInfo)) {
                return false;
            }
            PageMoveInfo pageMoveInfo = (PageMoveInfo) obj;
            return this.pageRank == pageMoveInfo.pageRank && this.animationDuration == pageMoveInfo.animationDuration;
        }

        public final int getAnimationDuration() {
            return this.animationDuration;
        }

        public final int getPageRank() {
            return this.pageRank;
        }

        public int hashCode() {
            return Integer.hashCode(this.animationDuration) + (Integer.hashCode(this.pageRank) * 31);
        }

        public String toString() {
            return android.support.v4.media.e.n("PageMoveInfo(pageRank=", this.pageRank, ", animationDuration=", this.animationDuration, ")");
        }

        public /* synthetic */ PageMoveInfo(int i6, int i10, int i11, kotlin.jvm.internal.f fVar) {
            this(i6, (i11 & 2) != 0 ? 0 : i10);
        }
    }
}
