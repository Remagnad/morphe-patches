.class public final Loj/c;
.super Landroidx/recyclerview/widget/r;
.source "SourceFile"


# instance fields
.field public final synthetic z:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Loj/c;->z:I

    invoke-direct {p0}, Landroidx/recyclerview/widget/r;-><init>()V

    return-void
.end method


# virtual methods
.method public final p(Landroidx/recyclerview/widget/t2;)Z
    .locals 2

    iget p0, p0, Loj/c;->z:I

    const/4 v0, 0x1

    const-string v1, "viewHolder"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return v0

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
