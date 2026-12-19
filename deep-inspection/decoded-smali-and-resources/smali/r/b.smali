.class public final Lr/b;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lc9/i0;Ls9/i0;Lkotlin/jvm/internal/z;I)V
    .locals 1

    const/4 v0, 0x3

    .line 1
    iput v0, p0, Lr/b;->e:I

    iput-object p1, p0, Lr/b;->i:Ljava/lang/Object;

    iput-object p2, p0, Lr/b;->j:Ljava/lang/Object;

    iput-object p3, p0, Lr/b;->k:Ljava/lang/Object;

    iput p4, p0, Lr/b;->h:I

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lkotlin/jvm/internal/z;Lc9/w0;ILs9/i0;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lr/b;->e:I

    .line 2
    iput-object p1, p0, Lr/b;->i:Ljava/lang/Object;

    iput-object p2, p0, Lr/b;->j:Ljava/lang/Object;

    iput p3, p0, Lr/b;->h:I

    iput-object p4, p0, Lr/b;->k:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lu9/c;)V
    .locals 12

    iget v0, p0, Lr/b;->e:I

    iget v1, p0, Lr/b;->h:I

    const-string v2, "302"

    iget-object v3, p0, Lr/b;->k:Ljava/lang/Object;

    iget-object v4, p0, Lr/b;->j:Ljava/lang/Object;

    iget-object p0, p0, Lr/b;->i:Ljava/lang/Object;

    const-string v5, "<anonymous parameter 0>"

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "cardItem"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lc9/i0;

    check-cast p0, Lc9/c;

    iget-object p0, p0, Lc9/c;->m:Landroid/content/pm/ShortcutInfo;

    if-eqz p0, :cond_1

    move-object p1, v4

    check-cast p1, Ls9/i0;

    iget-object p2, p1, Ls9/i0;->e:Landroid/content/Context;

    iget-object v0, p1, Ls9/i0;->i:Ls9/e;

    const-string v5, "launcherapps"

    invoke-virtual {p2, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    const-string v5, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {p2, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, p2

    check-cast v6, Landroid/content/pm/LauncherApps;

    :try_start_0
    invoke-virtual {p0}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-static {p1, p0}, Ls9/i0;->a(Ls9/i0;Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Intent;->getSourceBounds()Landroid/graphics/Rect;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {p0}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v11

    invoke-virtual/range {v6 .. v11}, Landroid/content/pm/LauncherApps;->startShortcut(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    iget p0, v0, Ls9/e;->s:I

    const/4 p2, 0x4

    if-ne p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    iget-object p0, v0, Ls9/e;->t:Ls9/z0;

    if-eqz p0, :cond_1

    check-cast p0, Lr9/j;

    invoke-virtual {p0}, Lr9/j;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "launcherApps Exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    check-cast v4, Ls9/i0;

    iget-object p0, v4, Ls9/i0;->i:Ls9/e;

    check-cast v3, Lkotlin/jvm/internal/z;

    iget-object p1, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p1, Lc9/w0;

    iget-object p1, p1, Lc9/w0;->b:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ls9/e;->a(Ljava/lang/String;)V

    sget-object p0, Li9/c;->e:Li9/c;

    iget-object p1, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p1, Lc9/w0;

    iget-object p1, p1, Lc9/w0;->a:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v1, p1}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    iget-object p0, v3, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p0, Lc9/w0;

    invoke-static {v4, p0, v1}, Ls9/i0;->b(Ls9/i0;Lc9/w0;I)V

    return-void

    :goto_2
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "<anonymous parameter 1>"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lkotlin/jvm/internal/z;

    iget-object p0, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p0, Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    sget-object p0, Li9/c;->e:Li9/c;

    check-cast v4, Lc9/w0;

    iget-object p1, v4, Lc9/w0;->a:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v1, p1}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    check-cast v3, Ls9/i0;

    invoke-static {v3, v4, v1}, Ls9/i0;->b(Ls9/i0;Lc9/w0;I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lr/b;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Lr/b;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :goto_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Lr/b;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
