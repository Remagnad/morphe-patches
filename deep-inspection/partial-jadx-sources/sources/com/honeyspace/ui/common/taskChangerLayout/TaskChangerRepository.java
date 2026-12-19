package com.honeyspace.ui.common.taskChangerLayout;

import android.content.Context;
import androidx.fragment.app.y;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import kotlinx.coroutines.flow.internal.CombineKt;
import mm.n;
import sf.e;
import uh.a;
import um.f;
import um.g;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class TaskChangerRepository implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String KEY_LAYOUT_TYPE = "key_layout_type";
    private static final String KEY_TASK_CHANGER_APP_LABEL = "task_changer_key_app_label";
    private static final String KEY_TASK_CHANGER_CIRCULAR_LIST = "key_circular_list";
    private static final String KEY_TASK_CHANGER_MINI_MODE = "task_changer_key_mini_mode";
    private static final String KEY_TASK_CHANGER_SEARCH_BAR = "task_changer_key_search_bar";
    private static final String KEY_TASK_CHANGER_TOGGLE = "key_toggle_plugin";
    private static final int SWITCH_OFF = 0;
    private static final int SWITCH_ON = 1;
    private static final SettingsKey<Integer> TASK_CHANGER_APP_LABEL;
    private static final SettingsKey<Integer> TASK_CHANGER_CIRCULAR_LIST;
    private static final SettingsKey<Integer> TASK_CHANGER_LAYOUT_TYPE;
    private static final SettingsKey<Integer> TASK_CHANGER_MINI_MODE;
    private static final SettingsKey<Integer> TASK_CHANGER_SEARCH_BAR;
    private static final SettingsKey<Integer> TASK_CHANGER_TOGGLE;
    private static final int defaultLayout;
    private final MutableStateFlow<Boolean> _appLabelEnabled;
    private final MutableStateFlow<Boolean> _circularListEnabled;
    private final MutableStateFlow<Boolean> _homeUpEnabled;
    private final MutableStateFlow<Boolean> _miniModeEnabled;
    private final MutableStateFlow<Boolean> _searchButtonEnabled;
    private final MutableStateFlow<Boolean> _suggestedAppsEnabled;
    private final MutableStateFlow<Boolean> _taskChangerEnabled;
    private final MutableStateFlow<Integer> _taskChangerLayout;
    private final StateFlow<Boolean> appLabelEnabled;
    private final StateFlow<Boolean> circularListEnabled;
    private final Context context;
    private final GlobalSettingsDataSource globalSettingsDataSource;
    private final StateFlow<Boolean> homeUpEnabled;
    private final CoroutineDispatcher immediateDispatcher;
    private final StateFlow<Boolean> miniModeEnabled;
    private final CoroutineScope scope;
    private final StateFlow<Boolean> searchButtonEnabled;
    private final StateFlow<Boolean> suggestedAppsEnabled;
    private final e suggestedAppsEnabledFlow;
    private final String tag;
    private final StateFlow<Boolean> taskChangerEnabled;
    private final StateFlow<Integer> taskChangerLayout;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$1", f = "TaskChangerRepository.kt", i = {}, l = {83}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements um.e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$1$1, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$1$1", f = "TaskChangerRepository.kt", i = {}, l = {82}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00921 extends SuspendLambda implements f {
            /* synthetic */ Object L$0;
            /* synthetic */ Object L$1;
            int label;
            final /* synthetic */ TaskChangerRepository this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00921(TaskChangerRepository taskChangerRepository, Continuation<? super C00921> continuation) {
                super(3, continuation);
                this.this$0 = taskChangerRepository;
            }

            @Override // um.f
            public final Object invoke(HomeUpDataSource.HomeUpFeature homeUpFeature, Integer num, Continuation<? super n> continuation) {
                C00921 c00921 = new C00921(this.this$0, continuation);
                c00921.L$0 = homeUpFeature;
                c00921.L$1 = num;
                return c00921.invokeSuspend(n.f17980a);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    a.l0(obj);
                    HomeUpDataSource.HomeUpFeature homeUpFeature = (HomeUpDataSource.HomeUpFeature) this.L$0;
                    Integer num = (Integer) this.L$1;
                    MutableStateFlow mutableStateFlow = this.this$0._taskChangerEnabled;
                    Boolean boolBoxBoolean = Boxing.boxBoolean(homeUpFeature.getEnabled() && num != null && num.intValue() == 1);
                    this.L$0 = null;
                    this.label = 1;
                    if (mutableStateFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }
        }

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow flowCombine = FlowKt.combine(TaskChangerRepository.this.getPreferenceDataSource().getHomeUp().getEnabled(), TaskChangerRepository.this.globalSettingsDataSource.get(TaskChangerRepository.TASK_CHANGER_TOGGLE), new C00921(TaskChangerRepository.this, null));
                this.label = 1;
                if (FlowKt.collect(flowCombine, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$2", f = "TaskChangerRepository.kt", i = {}, l = {95}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements um.e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$2$1", f = "TaskChangerRepository.kt", i = {}, l = {92}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements f {
            /* synthetic */ Object L$0;
            /* synthetic */ boolean Z$0;
            int label;
            final /* synthetic */ TaskChangerRepository this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(TaskChangerRepository taskChangerRepository, Continuation<? super AnonymousClass1> continuation) {
                super(3, continuation);
                this.this$0 = taskChangerRepository;
            }

            @Override // um.f
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                return invoke(((Boolean) obj).booleanValue(), (Integer) obj2, (Continuation<? super n>) obj3);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                int iIntValue;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    a.l0(obj);
                    boolean z2 = this.Z$0;
                    Integer num = (Integer) this.L$0;
                    MutableStateFlow mutableStateFlow = this.this$0._taskChangerLayout;
                    if (z2) {
                        k.k(num, "null cannot be cast to non-null type kotlin.Int");
                        iIntValue = num.intValue();
                    } else {
                        iIntValue = TaskChangerRepository.defaultLayout;
                    }
                    Integer numBoxInt = Boxing.boxInt(iIntValue);
                    this.label = 1;
                    if (mutableStateFlow.emit(numBoxInt, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }

            public final Object invoke(boolean z2, Integer num, Continuation<? super n> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.Z$0 = z2;
                anonymousClass1.L$0 = num;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow flowCombine = FlowKt.combine(TaskChangerRepository.this._taskChangerEnabled, TaskChangerRepository.this.globalSettingsDataSource.get(TaskChangerRepository.TASK_CHANGER_LAYOUT_TYPE), new AnonymousClass1(TaskChangerRepository.this, null));
                this.label = 1;
                if (FlowKt.collect(flowCombine, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$3, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$3", f = "TaskChangerRepository.kt", i = {}, l = {105}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass3 extends SuspendLambda implements um.e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$3$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$3$1", f = "TaskChangerRepository.kt", i = {}, l = {104}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements f {
            /* synthetic */ Object L$0;
            /* synthetic */ boolean Z$0;
            int label;
            final /* synthetic */ TaskChangerRepository this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(TaskChangerRepository taskChangerRepository, Continuation<? super AnonymousClass1> continuation) {
                super(3, continuation);
                this.this$0 = taskChangerRepository;
            }

            @Override // um.f
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                return invoke(((Boolean) obj).booleanValue(), (Integer) obj2, (Continuation<? super n>) obj3);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    a.l0(obj);
                    boolean z2 = this.Z$0;
                    Integer num = (Integer) this.L$0;
                    MutableStateFlow mutableStateFlow = this.this$0._miniModeEnabled;
                    Boolean boolBoxBoolean = Boxing.boxBoolean(z2 && num != null && num.intValue() == 1);
                    this.label = 1;
                    if (mutableStateFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }

            public final Object invoke(boolean z2, Integer num, Continuation<? super n> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.Z$0 = z2;
                anonymousClass1.L$0 = num;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass3(Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new AnonymousClass3(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow flowCombine = FlowKt.combine(TaskChangerRepository.this._taskChangerEnabled, TaskChangerRepository.this.globalSettingsDataSource.get(TaskChangerRepository.TASK_CHANGER_MINI_MODE), new AnonymousClass1(TaskChangerRepository.this, null));
                this.label = 1;
                if (FlowKt.collect(flowCombine, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$4", f = "TaskChangerRepository.kt", i = {}, l = {115}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements um.e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$4$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$4$1", f = "TaskChangerRepository.kt", i = {}, l = {114}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements f {
            /* synthetic */ Object L$0;
            /* synthetic */ boolean Z$0;
            int label;
            final /* synthetic */ TaskChangerRepository this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(TaskChangerRepository taskChangerRepository, Continuation<? super AnonymousClass1> continuation) {
                super(3, continuation);
                this.this$0 = taskChangerRepository;
            }

            @Override // um.f
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                return invoke(((Boolean) obj).booleanValue(), (Integer) obj2, (Continuation<? super n>) obj3);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    a.l0(obj);
                    boolean z2 = this.Z$0;
                    Integer num = (Integer) this.L$0;
                    MutableStateFlow mutableStateFlow = this.this$0._appLabelEnabled;
                    Boolean boolBoxBoolean = Boxing.boxBoolean(z2 && num != null && num.intValue() == 1);
                    this.label = 1;
                    if (mutableStateFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }

            public final Object invoke(boolean z2, Integer num, Continuation<? super n> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.Z$0 = z2;
                anonymousClass1.L$0 = num;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass4(Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new AnonymousClass4(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow flowCombine = FlowKt.combine(TaskChangerRepository.this._taskChangerEnabled, TaskChangerRepository.this.globalSettingsDataSource.get(TaskChangerRepository.TASK_CHANGER_APP_LABEL), new AnonymousClass1(TaskChangerRepository.this, null));
                this.label = 1;
                if (FlowKt.collect(flowCombine, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$5, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$5", f = "TaskChangerRepository.kt", i = {}, l = {125}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass5 extends SuspendLambda implements um.e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$5$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$5$1", f = "TaskChangerRepository.kt", i = {}, l = {124}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements f {
            /* synthetic */ Object L$0;
            /* synthetic */ boolean Z$0;
            int label;
            final /* synthetic */ TaskChangerRepository this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(TaskChangerRepository taskChangerRepository, Continuation<? super AnonymousClass1> continuation) {
                super(3, continuation);
                this.this$0 = taskChangerRepository;
            }

            @Override // um.f
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
                return invoke(((Boolean) obj).booleanValue(), (Integer) obj2, (Continuation<? super n>) obj3);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    a.l0(obj);
                    boolean z2 = this.Z$0;
                    Integer num = (Integer) this.L$0;
                    MutableStateFlow mutableStateFlow = this.this$0._searchButtonEnabled;
                    Boolean boolBoxBoolean = Boxing.boxBoolean(!z2 || (num != null && num.intValue() == 1));
                    this.label = 1;
                    if (mutableStateFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }

            public final Object invoke(boolean z2, Integer num, Continuation<? super n> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.Z$0 = z2;
                anonymousClass1.L$0 = num;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass5(Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new AnonymousClass5(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow flowCombine = FlowKt.combine(TaskChangerRepository.this._taskChangerEnabled, TaskChangerRepository.this.globalSettingsDataSource.get(TaskChangerRepository.Companion.getTASK_CHANGER_SEARCH_BAR()), new AnonymousClass1(TaskChangerRepository.this, null));
                this.label = 1;
                if (FlowKt.collect(flowCombine, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$6, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$6", f = "TaskChangerRepository.kt", i = {}, l = {130}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass6 extends SuspendLambda implements um.e {
        int label;

        public AnonymousClass6(Continuation<? super AnonymousClass6> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new AnonymousClass6(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                e eVar = TaskChangerRepository.this.suggestedAppsEnabledFlow;
                final TaskChangerRepository taskChangerRepository = TaskChangerRepository.this;
                FlowCollector flowCollector = new FlowCollector() { // from class: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository.6.1
                    @Override // kotlinx.coroutines.flow.FlowCollector
                    public /* bridge */ /* synthetic */ Object emit(Object obj2, Continuation continuation) {
                        return emit(((Boolean) obj2).booleanValue(), (Continuation<? super n>) continuation);
                    }

                    public final Object emit(boolean z2, Continuation<? super n> continuation) {
                        Object objEmit = taskChangerRepository._suggestedAppsEnabled.emit(Boxing.boxBoolean(z2), continuation);
                        return objEmit == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objEmit : n.f17980a;
                    }
                };
                this.label = 1;
                if (eVar.collect(flowCollector, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            throw new y();
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass6) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$7, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$7", f = "TaskChangerRepository.kt", i = {}, l = {147}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass7 extends SuspendLambda implements um.e {
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$7$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$7$1", f = "TaskChangerRepository.kt", i = {}, l = {142}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements g {
            /* synthetic */ Object L$0;
            /* synthetic */ Object L$1;
            /* synthetic */ boolean Z$0;
            int label;
            final /* synthetic */ TaskChangerRepository this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(TaskChangerRepository taskChangerRepository, Continuation<? super AnonymousClass1> continuation) {
                super(4, continuation);
                this.this$0 = taskChangerRepository;
            }

            @Override // um.g
            public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
                return invoke(((Boolean) obj).booleanValue(), (Integer) obj2, (Integer) obj3, (Continuation<? super n>) obj4);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.label;
                if (i6 == 0) {
                    a.l0(obj);
                    boolean z2 = this.Z$0;
                    Integer num = (Integer) this.L$0;
                    Integer num2 = (Integer) this.L$1;
                    MutableStateFlow mutableStateFlow = this.this$0._circularListEnabled;
                    Boolean boolBoxBoolean = Boxing.boxBoolean(z2 && ((num != null && num.intValue() == 3) || (num != null && num.intValue() == 4)) && num2 != null && num2.intValue() == 1);
                    this.L$0 = null;
                    this.label = 1;
                    if (mutableStateFlow.emit(boolBoxBoolean, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    a.l0(obj);
                }
                return n.f17980a;
            }

            public final Object invoke(boolean z2, Integer num, Integer num2, Continuation<? super n> continuation) {
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, continuation);
                anonymousClass1.Z$0 = z2;
                anonymousClass1.L$0 = num;
                anonymousClass1.L$1 = num2;
                return anonymousClass1.invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass7(Continuation<? super AnonymousClass7> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new AnonymousClass7(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Flow flowCombine = FlowKt.combine(TaskChangerRepository.this._taskChangerEnabled, TaskChangerRepository.this.globalSettingsDataSource.get(TaskChangerRepository.TASK_CHANGER_LAYOUT_TYPE), TaskChangerRepository.this.globalSettingsDataSource.get(TaskChangerRepository.Companion.getTASK_CHANGER_CIRCULAR_LIST()), new AnonymousClass1(TaskChangerRepository.this, null));
                this.label = 1;
                if (FlowKt.collect(flowCombine, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass7) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        public final SettingsKey<Integer> getTASK_CHANGER_CIRCULAR_LIST() {
            return TaskChangerRepository.TASK_CHANGER_CIRCULAR_LIST;
        }

        public final SettingsKey<Integer> getTASK_CHANGER_SEARCH_BAR() {
            return TaskChangerRepository.TASK_CHANGER_SEARCH_BAR;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1", f = "TaskChangerRepository.kt", i = {}, l = {172}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03081 extends SuspendLambda implements um.e {
        final /* synthetic */ um.a $callback;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03081(um.a aVar, Continuation<? super C03081> continuation) {
            super(2, continuation);
            this.$callback = aVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TaskChangerRepository.this.new C03081(this.$callback, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                final Flow[] flowArr = {TaskChangerRepository.this.getTaskChangerEnabled(), TaskChangerRepository.this.getTaskChangerLayout(), TaskChangerRepository.this.getMiniModeEnabled(), TaskChangerRepository.this.getSuggestedAppsEnabled(), TaskChangerRepository.this.getSearchButtonEnabled(), TaskChangerRepository.this.getAppLabelEnabled(), TaskChangerRepository.this.getCircularListEnabled()};
                final TaskChangerRepository taskChangerRepository = TaskChangerRepository.this;
                final um.a aVar = this.$callback;
                Flow<n> flow = new Flow<n>() { // from class: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1

                    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$2, reason: invalid class name */
                    public static final class AnonymousClass2 extends kotlin.jvm.internal.k implements um.a {
                        final /* synthetic */ Flow[] $flows;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        public AnonymousClass2(Flow[] flowArr) {
                            super(0);
                            this.$flows = flowArr;
                        }

                        @Override // um.a
                        /* JADX INFO: renamed from: invoke */
                        public final Object[] mo181invoke() {
                            return new Object[this.$flows.length];
                        }
                    }

                    /* JADX INFO: renamed from: com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3, reason: invalid class name */
                    @DebugMetadata(c = "com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository$collectTaskChangerOption$1$invokeSuspend$$inlined$combine$1$3", f = "TaskChangerRepository.kt", i = {}, l = {238}, m = "invokeSuspend", n = {}, s = {})
                    public static final class AnonymousClass3 extends SuspendLambda implements f {
                        final /* synthetic */ um.a $callback$inlined;
                        private /* synthetic */ Object L$0;
                        /* synthetic */ Object L$1;
                        int label;
                        final /* synthetic */ TaskChangerRepository this$0;

                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        public AnonymousClass3(Continuation continuation, TaskChangerRepository taskChangerRepository, um.a aVar) {
                            super(3, continuation);
                            this.this$0 = taskChangerRepository;
                            this.$callback$inlined = aVar;
                        }

                        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                        public final Object invokeSuspend(Object obj) {
                            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                            int i6 = this.label;
                            n nVar = n.f17980a;
                            if (i6 == 0) {
                                a.l0(obj);
                                FlowCollector flowCollector = (FlowCollector) this.L$0;
                                Object[] objArr = (Object[]) this.L$1;
                                LogTagBuildersKt.info(this.this$0, "runAndCollectTaskChangerOption, taskChangerEnabled = " + objArr[0] + ", taskChangerLayout = " + objArr[1] + ", miniModeEnabled = " + objArr[2] + ", suggestedAppsEnabled = " + objArr[3] + ", searchButtonEnabled = " + objArr[4] + ", appLabelEnabled = " + objArr[5] + ", circularListEnabled = " + objArr[6]);
                                this.$callback$inlined.mo181invoke();
                                this.label = 1;
                                if (flowCollector.emit(nVar, this) == coroutine_suspended) {
                                    return coroutine_suspended;
                                }
                            } else {
                                if (i6 != 1) {
                                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                }
                                a.l0(obj);
                            }
                            return nVar;
                        }

                        @Override // um.f
                        public final Object invoke(FlowCollector<? super n> flowCollector, Object[] objArr, Continuation<? super n> continuation) {
                            AnonymousClass3 anonymousClass3 = new AnonymousClass3(continuation, this.this$0, this.$callback$inlined);
                            anonymousClass3.L$0 = flowCollector;
                            anonymousClass3.L$1 = objArr;
                            return anonymousClass3.invokeSuspend(n.f17980a);
                        }
                    }

                    @Override // kotlinx.coroutines.flow.Flow
                    public Object collect(FlowCollector<? super n> flowCollector, Continuation continuation) {
                        Flow[] flowArr2 = flowArr;
                        Object objCombineInternal = CombineKt.combineInternal(flowCollector, flowArr2, new AnonymousClass2(flowArr2), new AnonymousClass3(null, taskChangerRepository, aVar), continuation);
                        return objCombineInternal == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCombineInternal : n.f17980a;
                    }
                };
                this.label = 1;
                if (FlowKt.collect(flow, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03081) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    static {
        boolean zIsTabletModel = ModelFeature.Companion.isTabletModel();
        defaultLayout = zIsTabletModel ? 1 : 0;
        SettingsKey.Type type = SettingsKey.Type.SECURE;
        SettingsKey.Data data = SettingsKey.Data.INT;
        TASK_CHANGER_TOGGLE = new SettingsKey<>(type, KEY_TASK_CHANGER_TOGGLE, data, 0);
        TASK_CHANGER_LAYOUT_TYPE = new SettingsKey<>(type, KEY_LAYOUT_TYPE, data, Integer.valueOf(zIsTabletModel ? 1 : 0));
        TASK_CHANGER_MINI_MODE = new SettingsKey<>(type, KEY_TASK_CHANGER_MINI_MODE, data, 0);
        TASK_CHANGER_APP_LABEL = new SettingsKey<>(type, KEY_TASK_CHANGER_APP_LABEL, data, 0);
        TASK_CHANGER_SEARCH_BAR = new SettingsKey<>(type, KEY_TASK_CHANGER_SEARCH_BAR, data, 1);
        TASK_CHANGER_CIRCULAR_LIST = new SettingsKey<>(type, KEY_TASK_CHANGER_CIRCULAR_LIST, data, 0);
    }

    @Inject
    public TaskChangerRepository(GlobalSettingsDataSource globalSettingsDataSource, e eVar, @ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        k.m(globalSettingsDataSource, "globalSettingsDataSource");
        k.m(eVar, "suggestedAppsEnabledFlow");
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "immediateDispatcher");
        this.globalSettingsDataSource = globalSettingsDataSource;
        this.suggestedAppsEnabledFlow = eVar;
        this.context = context;
        this.scope = coroutineScope;
        this.immediateDispatcher = coroutineDispatcher;
        this.tag = "TaskChangerRepository";
        Boolean bool = Boolean.FALSE;
        MutableStateFlow<Boolean> MutableStateFlow = StateFlowKt.MutableStateFlow(bool);
        this._homeUpEnabled = MutableStateFlow;
        this.homeUpEnabled = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow<Boolean> MutableStateFlow2 = StateFlowKt.MutableStateFlow(bool);
        this._taskChangerEnabled = MutableStateFlow2;
        this.taskChangerEnabled = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow<Integer> MutableStateFlow3 = StateFlowKt.MutableStateFlow(Integer.valueOf(defaultLayout));
        this._taskChangerLayout = MutableStateFlow3;
        this.taskChangerLayout = FlowKt.asStateFlow(MutableStateFlow3);
        MutableStateFlow<Boolean> MutableStateFlow4 = StateFlowKt.MutableStateFlow(bool);
        this._miniModeEnabled = MutableStateFlow4;
        this.miniModeEnabled = FlowKt.asStateFlow(MutableStateFlow4);
        MutableStateFlow<Boolean> MutableStateFlow5 = StateFlowKt.MutableStateFlow(bool);
        this._appLabelEnabled = MutableStateFlow5;
        this.appLabelEnabled = FlowKt.asStateFlow(MutableStateFlow5);
        Boolean bool2 = Boolean.TRUE;
        MutableStateFlow<Boolean> MutableStateFlow6 = StateFlowKt.MutableStateFlow(bool2);
        this._searchButtonEnabled = MutableStateFlow6;
        this.searchButtonEnabled = FlowKt.asStateFlow(MutableStateFlow6);
        MutableStateFlow<Boolean> MutableStateFlow7 = StateFlowKt.MutableStateFlow(bool2);
        this._suggestedAppsEnabled = MutableStateFlow7;
        this.suggestedAppsEnabled = FlowKt.asStateFlow(MutableStateFlow7);
        MutableStateFlow<Boolean> MutableStateFlow8 = StateFlowKt.MutableStateFlow(bool2);
        this._circularListEnabled = MutableStateFlow8;
        this.circularListEnabled = FlowKt.asStateFlow(MutableStateFlow8);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass1(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass2(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass3(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass4(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass5(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass6(null), 2, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass7(null), 2, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PreferenceDataSource getPreferenceDataSource() {
        return HoneySpaceUtility.DefaultImpls.getPreferenceDataSource$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    public final void collectTaskChangerOption(CoroutineScope coroutineScope, um.a aVar) {
        k.m(coroutineScope, "scope");
        k.m(aVar, "callback");
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, this.immediateDispatcher, null, new C03081(aVar, null), 2, null);
    }

    public final StateFlow<Boolean> getAppLabelEnabled() {
        return this.appLabelEnabled;
    }

    public final StateFlow<Boolean> getCircularListEnabled() {
        return this.circularListEnabled;
    }

    public final StateFlow<Boolean> getHomeUpEnabled() {
        return this.homeUpEnabled;
    }

    public final StateFlow<Boolean> getMiniModeEnabled() {
        return this.miniModeEnabled;
    }

    public final StateFlow<Boolean> getSearchButtonEnabled() {
        return this.searchButtonEnabled;
    }

    public final StateFlow<Boolean> getSuggestedAppsEnabled() {
        return this.suggestedAppsEnabled;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final StateFlow<Boolean> getTaskChangerEnabled() {
        return this.taskChangerEnabled;
    }

    public final StateFlow<Integer> getTaskChangerLayout() {
        return this.taskChangerLayout;
    }
}
