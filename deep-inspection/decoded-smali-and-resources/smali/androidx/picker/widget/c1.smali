.class public final Landroidx/picker/widget/c1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public final synthetic e:I

.field public h:Z


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Landroidx/picker/widget/c1;->e:I

    .line 3
    invoke-direct {p0, v0}, Landroidx/picker/widget/c1;-><init>(I)V

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Landroidx/picker/widget/c1;->e:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/picker/widget/c1;->h:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x1

    iput p1, p0, Landroidx/picker/widget/c1;->e:I

    .line 2
    invoke-direct {p0, p1}, Landroidx/picker/widget/c1;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .locals 3

    iget v0, p0, Landroidx/picker/widget/c1;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput-boolean v2, p0, Landroidx/picker/widget/c1;->h:Z

    return v1

    :goto_0
    iput-boolean v2, p0, Landroidx/picker/widget/c1;->h:Z

    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
