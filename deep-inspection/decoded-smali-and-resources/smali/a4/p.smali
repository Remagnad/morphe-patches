.class public final synthetic La4/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La4/w;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La4/x;

.field public final synthetic c:F


# direct methods
.method public synthetic constructor <init>(La4/x;FI)V
    .locals 0

    iput p3, p0, La4/p;->a:I

    iput-object p1, p0, La4/p;->b:La4/x;

    iput p2, p0, La4/p;->c:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget v0, p0, La4/p;->a:I

    iget v1, p0, La4/p;->c:F

    iget-object p0, p0, La4/p;->b:La4/x;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, v1}, La4/x;->s(F)V

    return-void

    :pswitch_1
    invoke-virtual {p0, v1}, La4/x;->t(F)V

    return-void

    :goto_0
    invoke-virtual {p0, v1}, La4/x;->o(F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
