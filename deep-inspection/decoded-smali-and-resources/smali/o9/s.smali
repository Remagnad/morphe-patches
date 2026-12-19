.class public final Lo9/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lo9/k0;


# direct methods
.method public synthetic constructor <init>(Lo9/k0;I)V
    .locals 0

    iput p2, p0, Lo9/s;->e:I

    iput-object p1, p0, Lo9/s;->h:Lo9/k0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    iget v0, p0, Lo9/s;->e:I

    iget-object p0, p0, Lo9/s;->h:Lo9/k0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lo9/k0;->i:Lo9/q;

    invoke-virtual {v0, p1}, Lo9/q;->a(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljava/lang/String;

    iget-object p0, p0, Lo9/k0;->i:Lo9/q;

    invoke-virtual {p0, p2}, Lo9/q;->a(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :pswitch_1
    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lo9/k0;->i:Lo9/q;

    invoke-virtual {v0, p1}, Lo9/q;->a(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljava/lang/String;

    iget-object p0, p0, Lo9/k0;->i:Lo9/q;

    invoke-virtual {p0, p2}, Lo9/q;->a(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    :goto_0
    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lo9/k0;->i:Lo9/q;

    invoke-virtual {v0, p1}, Lo9/q;->a(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljava/lang/String;

    iget-object p0, p0, Lo9/k0;->i:Lo9/q;

    invoke-virtual {p0, p2}, Lo9/q;->a(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
