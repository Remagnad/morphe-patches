.class final Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;->save(Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.preference.BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2"
    f = "BasePreferenceDataSource.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $easyModeWidgetDarkMatch:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field final synthetic $easyModeWidgetTheme:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field final synthetic $easyModeWidgetTransparency:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field final synthetic $easyModeWidgetType:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field final synthetic $key:Ljava/lang/String;

.field final synthetic $value:Ljava/lang/Object;

.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lj1/d;Ljava/lang/Object;Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;Lj1/d;Lj1/d;Lj1/d;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lj1/d;",
            "Ljava/lang/Object;",
            "Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;",
            "Lj1/d;",
            "Lj1/d;",
            "Lj1/d;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$key:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetTheme:Lj1/d;

    iput-object p3, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    iput-object p4, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;

    iput-object p5, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetType:Lj1/d;

    iput-object p6, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetTransparency:Lj1/d;

    iput-object p7, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetDarkMatch:Lj1/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance v9, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$key:Ljava/lang/String;

    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetTheme:Lj1/d;

    iget-object v3, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    iget-object v4, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;

    iget-object v5, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetType:Lj1/d;

    iget-object v6, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetTransparency:Lj1/d;

    iget-object v7, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetDarkMatch:Lj1/d;

    move-object v0, v9

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;-><init>(Ljava/lang/String;Lj1/d;Ljava/lang/Object;Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;Lj1/d;Lj1/d;Lj1/d;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v9, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->L$0:Ljava/lang/Object;

    return-object v9
.end method

.method public final invoke(Lj1/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lj1/a;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lj1/a;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->invoke(Lj1/a;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->L$0:Ljava/lang/Object;

    check-cast p1, Lj1/a;

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$key:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "null cannot be cast to non-null type kotlin.Int"

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "easy_mode_type_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetType:Lj1/d;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {p1, v0, v1}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;->access$get_widgetType$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    invoke-interface {p1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "easy_mode_widget_theme_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetTheme:Lj1/d;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {p1, v0, v1}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;->access$get_theme$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    invoke-interface {p1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :sswitch_2
    const-string v1, "easy_mode_widget_dark_mode_match_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetDarkMatch:Lj1/d;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    const-string v2, "null cannot be cast to non-null type kotlin.Boolean"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {p1, v0, v1}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;->access$get_darkModeMatch$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    invoke-interface {p1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :sswitch_3
    const-string v1, "easy_mode_widget_transparency_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$easyModeWidgetTransparency:Lj1/d;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {p1, v0, v1}, Lj1/a;->d(Lj1/d;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->this$0:Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;

    invoke-static {p1}, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;->access$get_transparency$p(Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$value:Ljava/lang/Object;

    invoke-interface {p1, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1$save$2;->$key:Ljava/lang/String;

    const-string p1, "[save] not support key : "

    const-string v0, "BasePreferenceDataSource"

    invoke-static {p1, p0, v0}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x48684795 -> :sswitch_3
        -0x1d9dc0d7 -> :sswitch_2
        0x3a4493d2 -> :sswitch_1
        0x79bfab26 -> :sswitch_0
    .end sparse-switch
.end method
