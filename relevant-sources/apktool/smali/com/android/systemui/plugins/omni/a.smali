.class public final synthetic Lcom/android/systemui/plugins/omni/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/android/systemui/plugins/omni/AssistStateManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/plugins/omni/AssistStateManager;I)V
    .locals 0

    iput p2, p0, Lcom/android/systemui/plugins/omni/a;->a:I

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/a;->b:Lcom/android/systemui/plugins/omni/AssistStateManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lcom/android/systemui/plugins/omni/a;->a:I

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/a;->b:Lcom/android/systemui/plugins/omni/AssistStateManager;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/app/appsearch/GlobalSearchSession;

    invoke-static {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->c(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/app/appsearch/GlobalSearchSession;)V

    return-void

    :pswitch_1
    check-cast p1, Landroid/app/appsearch/AppSearchResult;

    invoke-static {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->e(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/app/appsearch/AppSearchResult;)V

    return-void

    :pswitch_2
    check-cast p1, Landroid/content/Intent;

    invoke-static {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->f(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/content/Intent;)V

    return-void

    :goto_0
    check-cast p1, Landroid/app/appsearch/GlobalSearchSession;

    invoke-static {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->b(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/app/appsearch/GlobalSearchSession;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
