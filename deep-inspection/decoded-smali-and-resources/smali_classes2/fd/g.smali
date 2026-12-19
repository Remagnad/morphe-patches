.class public final Lfd/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lfd/h;


# direct methods
.method public synthetic constructor <init>(Lfd/h;I)V
    .locals 0

    iput p2, p0, Lfd/g;->e:I

    iput-object p1, p0, Lfd/g;->h:Lfd/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    iget p2, p0, Lfd/g;->e:I

    iget-object p3, p0, Lfd/g;->h:Lfd/h;

    const-string p4, "view"

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-static {p3, p1}, Lfd/h;->a(Lfd/h;Landroid/view/View;)V

    return-void

    :goto_0
    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-static {p3, p1}, Lfd/h;->a(Lfd/h;Landroid/view/View;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
