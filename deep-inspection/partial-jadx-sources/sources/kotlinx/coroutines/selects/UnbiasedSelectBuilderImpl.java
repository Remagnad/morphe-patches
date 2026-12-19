package kotlinx.coroutines.selects;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class UnbiasedSelectBuilderImpl<R> implements SelectBuilder<R> {
    private final ArrayList<a> clauses = new ArrayList<>();
    private final SelectBuilderImpl<R> instance;

    /* JADX INFO: renamed from: kotlinx.coroutines.selects.UnbiasedSelectBuilderImpl$invoke$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        final /* synthetic */ c $block;
        final /* synthetic */ SelectClause0 $this_invoke;
        final /* synthetic */ UnbiasedSelectBuilderImpl<R> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass1(SelectClause0 selectClause0, UnbiasedSelectBuilderImpl<? super R> unbiasedSelectBuilderImpl, c cVar) {
            super(0);
            this.$this_invoke = selectClause0;
            this.this$0 = unbiasedSelectBuilderImpl;
            this.$block = cVar;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            invoke();
            return n.f17980a;
        }

        public final void invoke() {
            this.$this_invoke.registerSelectClause0(this.this$0.getInstance(), this.$block);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.selects.UnbiasedSelectBuilderImpl$invoke$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements a {
        final /* synthetic */ e $block;
        final /* synthetic */ SelectClause1<Q> $this_invoke;
        final /* synthetic */ UnbiasedSelectBuilderImpl<R> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(SelectClause1<? extends Q> selectClause1, UnbiasedSelectBuilderImpl<? super R> unbiasedSelectBuilderImpl, e eVar) {
            super(0);
            this.$this_invoke = selectClause1;
            this.this$0 = unbiasedSelectBuilderImpl;
            this.$block = eVar;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            invoke();
            return n.f17980a;
        }

        /* JADX WARN: Type inference incomplete: some casts might be missing */
        public final void invoke() {
            this.$this_invoke.registerSelectClause1(this.this$0.getInstance(), this.$block);
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.selects.UnbiasedSelectBuilderImpl$invoke$3, reason: invalid class name */
    public static final class AnonymousClass3 extends k implements a {
        final /* synthetic */ e $block;
        final /* synthetic */ P $param;
        final /* synthetic */ SelectClause2<P, Q> $this_invoke;
        final /* synthetic */ UnbiasedSelectBuilderImpl<R> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass3(SelectClause2<? super P, ? extends Q> selectClause2, UnbiasedSelectBuilderImpl<? super R> unbiasedSelectBuilderImpl, P p10, e eVar) {
            super(0);
            this.$this_invoke = selectClause2;
            this.this$0 = unbiasedSelectBuilderImpl;
            this.$param = p10;
            this.$block = eVar;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            invoke();
            return n.f17980a;
        }

        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        /*  JADX ERROR: JadxRuntimeException in pass: FinishTypeInference
            jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r1v2 boolean
            	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:236)
            	at jadx.core.dex.visitors.typeinference.FinishTypeInference.lambda$visit$0(FinishTypeInference.java:27)
            	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
            	at jadx.core.dex.visitors.typeinference.FinishTypeInference.visit(FinishTypeInference.java:22)
            */
        public final void invoke() {
            /*
                r3 = this;
                kotlinx.coroutines.selects.SelectClause2<P, Q> r0 = r3.$this_invoke
                kotlinx.coroutines.selects.UnbiasedSelectBuilderImpl<R> r1 = r3.this$0
                kotlinx.coroutines.selects.SelectBuilderImpl r1 = r1.getInstance()
                P r2 = r3.$param
                um.e r3 = r3.$block
                r0.registerSelectClause2(r1, r2, r3)
                return
            */
            throw new UnsupportedOperationException("Method not decompiled: kotlinx.coroutines.selects.UnbiasedSelectBuilderImpl.AnonymousClass3.invoke():void");
        }
    }

    /* JADX INFO: renamed from: kotlinx.coroutines.selects.UnbiasedSelectBuilderImpl$onTimeout$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03961 extends k implements a {
        final /* synthetic */ c $block;
        final /* synthetic */ long $timeMillis;
        final /* synthetic */ UnbiasedSelectBuilderImpl<R> this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public C03961(UnbiasedSelectBuilderImpl<? super R> unbiasedSelectBuilderImpl, long j10, c cVar) {
            super(0);
            this.this$0 = unbiasedSelectBuilderImpl;
            this.$timeMillis = j10;
            this.$block = cVar;
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            invoke();
            return n.f17980a;
        }

        public final void invoke() {
            this.this$0.getInstance().onTimeout(this.$timeMillis, this.$block);
        }
    }

    public UnbiasedSelectBuilderImpl(Continuation<? super R> continuation) {
        this.instance = new SelectBuilderImpl<>(continuation);
    }

    public final ArrayList<a> getClauses() {
        return this.clauses;
    }

    public final SelectBuilderImpl<R> getInstance() {
        return this.instance;
    }

    public final void handleBuilderException(Throwable th2) {
        this.instance.handleBuilderException(th2);
    }

    public final Object initSelectResult() {
        if (!this.instance.isSelected()) {
            try {
                Collections.shuffle(this.clauses);
                Iterator<T> it = this.clauses.iterator();
                while (it.hasNext()) {
                    ((a) it.next()).mo181invoke();
                }
            } catch (Throwable th2) {
                this.instance.handleBuilderException(th2);
            }
        }
        return this.instance.getResult();
    }

    @Override // kotlinx.coroutines.selects.SelectBuilder
    public <P, Q> void invoke(SelectClause2<? super P, ? extends Q> selectClause2, e eVar) {
        SelectBuilder.DefaultImpls.invoke(this, selectClause2, eVar);
    }

    @Override // kotlinx.coroutines.selects.SelectBuilder
    public void onTimeout(long j10, c cVar) {
        this.clauses.add(new C03961(this, j10, cVar));
    }

    @Override // kotlinx.coroutines.selects.SelectBuilder
    public void invoke(SelectClause0 selectClause0, c cVar) {
        this.clauses.add(new AnonymousClass1(selectClause0, this, cVar));
    }

    @Override // kotlinx.coroutines.selects.SelectBuilder
    public <Q> void invoke(SelectClause1<? extends Q> selectClause1, e eVar) {
        this.clauses.add(new AnonymousClass2(selectClause1, this, eVar));
    }

    @Override // kotlinx.coroutines.selects.SelectBuilder
    public <P, Q> void invoke(SelectClause2<? super P, ? extends Q> selectClause2, P p10, e eVar) {
        this.clauses.add(new AnonymousClass3(selectClause2, this, p10, eVar));
    }
}
