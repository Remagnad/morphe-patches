.class public final synthetic Leb/q1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lr2/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Leb/r1;


# direct methods
.method public synthetic constructor <init>(Leb/r1;I)V
    .locals 0

    iput p2, p0, Leb/q1;->e:I

    iput-object p1, p0, Leb/q1;->h:Leb/r1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(I)V
    .locals 2

    iget v0, p0, Leb/q1;->e:I

    iget-object p0, p0, Leb/q1;->h:Leb/r1;

    const-string v1, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Leb/r1;->b(I)V

    return-void

    :goto_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Leb/r1;->b(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
