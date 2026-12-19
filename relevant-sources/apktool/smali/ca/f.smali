.class public final Lca/f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

.field public h:Landroidx/preference/SwitchPreferenceCompat;

.field public i:Lf9/c1;

.field public j:Landroidx/preference/SwitchPreferenceCompat;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

.field public m:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lca/f;->l:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lca/f;->k:Ljava/lang/Object;

    iget p1, p0, Lca/f;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lca/f;->m:I

    sget p1, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    iget-object p1, p0, Lca/f;->l:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->w(Landroidx/preference/SwitchPreferenceCompat;Lf9/c1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
