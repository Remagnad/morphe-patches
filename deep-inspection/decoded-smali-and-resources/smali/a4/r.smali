.class public final synthetic La4/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements La4/w;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:La4/x;


# direct methods
.method public synthetic constructor <init>(La4/x;I)V
    .locals 0

    iput p2, p0, La4/r;->a:I

    iput-object p1, p0, La4/r;->b:La4/x;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, La4/r;->a:I

    iget-object p0, p0, La4/r;->b:La4/x;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, La4/x;->k()V

    return-void

    :goto_0
    invoke-virtual {p0}, La4/x;->i()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
