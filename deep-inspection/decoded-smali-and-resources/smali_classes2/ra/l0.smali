.class public final synthetic Lra/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final synthetic e:Lra/p0;


# direct methods
.method public synthetic constructor <init>(Lra/p0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lra/l0;->e:Lra/p0;

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 1

    const-string v0, "this$0"

    iget-object p0, p0, Lra/l0;->e:Lra/p0;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lra/p0;->f:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-void
.end method
