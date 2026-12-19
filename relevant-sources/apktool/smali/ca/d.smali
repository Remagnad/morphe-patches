.class public final Lca/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lca/d;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lca/d;

    iget-object p0, p0, Lca/d;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    invoke-direct {p1, p0, p2}, Lca/d;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lca/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lca/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lca/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget p1, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    iget-object p0, p0, Lca/d;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object p1

    const-string v0, "all_apps"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceGroup;->Y(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->x(Landroidx/preference/SwitchPreferenceCompat;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
