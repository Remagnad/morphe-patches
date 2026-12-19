.class public final synthetic Lt9/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lum/c;


# direct methods
.method public synthetic constructor <init>(ILum/c;)V
    .locals 0

    iput p1, p0, Lt9/h;->e:I

    iput-object p2, p0, Lt9/h;->h:Lum/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget v0, p0, Lt9/h;->e:I

    iget-object p0, p0, Lt9/h;->h:Lum/c;

    const-string v1, "$tmp0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :goto_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
