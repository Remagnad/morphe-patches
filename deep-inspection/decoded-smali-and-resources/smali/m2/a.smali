.class public final synthetic Lm2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/DisposableHandle;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lkotlinx/coroutines/DisposableHandle;

.field public final synthetic i:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/DisposableHandle;Ljava/util/ArrayList;I)V
    .locals 0

    iput p3, p0, Lm2/a;->e:I

    iput-object p1, p0, Lm2/a;->h:Lkotlinx/coroutines/DisposableHandle;

    iput-object p2, p0, Lm2/a;->i:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final dispose()V
    .locals 2

    iget v0, p0, Lm2/a;->e:I

    iget-object v1, p0, Lm2/a;->i:Ljava/util/List;

    iget-object p0, p0, Lm2/a;->h:Lkotlinx/coroutines/DisposableHandle;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Landroidx/picker/loader/select/AllAppsSelectableItem;->d(Lkotlinx/coroutines/DisposableHandle;Ljava/util/List;)V

    return-void

    :goto_0
    invoke-static {p0, v1}, Landroidx/picker/loader/select/CategorySelectableItem;->d(Lkotlinx/coroutines/DisposableHandle;Ljava/util/List;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
