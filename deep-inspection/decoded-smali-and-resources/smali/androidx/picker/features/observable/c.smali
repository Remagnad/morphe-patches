.class public final synthetic Landroidx/picker/features/observable/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/DisposableHandle;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/features/observable/ObservableProperty;

.field public final synthetic i:Lum/e;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/features/observable/ObservableProperty;Lum/e;I)V
    .locals 0

    iput p3, p0, Landroidx/picker/features/observable/c;->e:I

    iput-object p1, p0, Landroidx/picker/features/observable/c;->h:Landroidx/picker/features/observable/ObservableProperty;

    iput-object p2, p0, Landroidx/picker/features/observable/c;->i:Lum/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final dispose()V
    .locals 2

    iget v0, p0, Landroidx/picker/features/observable/c;->e:I

    iget-object v1, p0, Landroidx/picker/features/observable/c;->i:Lum/e;

    iget-object p0, p0, Landroidx/picker/features/observable/c;->h:Landroidx/picker/features/observable/ObservableProperty;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Landroidx/picker/features/observable/ObservableProperty;->b(Landroidx/picker/features/observable/ObservableProperty;Lum/e;)V

    return-void

    :goto_0
    invoke-static {p0, v1}, Landroidx/picker/features/observable/ObservableProperty;->c(Landroidx/picker/features/observable/ObservableProperty;Lum/e;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
