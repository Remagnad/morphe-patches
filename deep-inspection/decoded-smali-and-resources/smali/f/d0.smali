.class public final synthetic Lf/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field public final synthetic e:Lf/l0;


# direct methods
.method public synthetic constructor <init>(Lf/l0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf/d0;->e:Lf/l0;

    return-void
.end method


# virtual methods
.method public final onBackInvoked()V
    .locals 0

    iget-object p0, p0, Lf/d0;->e:Lf/l0;

    invoke-virtual {p0}, Lf/l0;->G()Z

    return-void
.end method
