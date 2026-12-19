.class public final Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/Flow<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic $default$inlined:Ljava/lang/Object;

.field final synthetic $this_default$inlined:Lj1/d;

.field final synthetic $this_unsafeTransform$inlined:Lkotlinx/coroutines/flow/Flow;

.field final synthetic this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Lj1/d;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1;->$this_unsafeTransform$inlined:Lkotlinx/coroutines/flow/Flow;

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iput-object p3, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1;->$this_default$inlined:Lj1/d;

    iput-object p4, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1;->$default$inlined:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method public collect$$forInline(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    new-instance p1, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1$1;

    invoke-direct {p1, p0, p2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1$1;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$default$1$invokeSuspend$$inlined$map$1;Lkotlin/coroutines/Continuation;)V

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method
