.class public final Lcom/android/systemui/flags/FlagManager$getFlagsFuture$1$1;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/flags/FlagManager$getFlagsFuture$1;->attachCompleter(Ld0/i;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $completer:Ld0/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld0/i;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ld0/i;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld0/i;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemui/flags/FlagManager$getFlagsFuture$1$1;->$completer:Ld0/i;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "intent"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/content/BroadcastReceiver;->getResultExtras(Z)Landroid/os/Bundle;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    const-string v1, "flags"

    const-class v2, Lcom/android/systemui/flags/ParcelableFlag;

    invoke-virtual {p2, v1, v2}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    const/4 v1, 0x1

    if-eqz p2, :cond_3

    iget-object p0, p0, Lcom/android/systemui/flags/FlagManager$getFlagsFuture$1$1;->$completer:Ld0/i;

    iput-boolean v1, p0, Ld0/i;->d:Z

    iget-object v2, p0, Ld0/i;->b:Ld0/l;

    if-eqz v2, :cond_2

    iget-object v2, v2, Ld0/l;->h:Ld0/k;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Ld0/h;->l:Lg/b;

    invoke-virtual {v3, v2, v0, p2}, Lg/b;->b(Ld0/h;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {v2}, Ld0/h;->b(Ld0/h;)V

    move p2, v1

    goto :goto_1

    :cond_1
    move p2, p1

    :goto_1
    if-eqz p2, :cond_2

    move p1, v1

    :cond_2
    if-eqz p1, :cond_6

    iput-object v0, p0, Ld0/i;->a:Ljava/lang/Object;

    iput-object v0, p0, Ld0/i;->b:Ld0/l;

    iput-object v0, p0, Ld0/i;->c:Ld0/m;

    goto :goto_3

    :cond_3
    iget-object p0, p0, Lcom/android/systemui/flags/FlagManager$getFlagsFuture$1$1;->$completer:Ld0/i;

    new-instance p2, Lcom/android/systemui/flags/NoFlagResultsException;

    invoke-direct {p2}, Lcom/android/systemui/flags/NoFlagResultsException;-><init>()V

    iput-boolean v1, p0, Ld0/i;->d:Z

    iget-object v2, p0, Ld0/i;->b:Ld0/l;

    if-eqz v2, :cond_5

    iget-object v2, v2, Ld0/l;->h:Ld0/k;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ld0/c;

    invoke-direct {v3, p2}, Ld0/c;-><init>(Ljava/lang/Throwable;)V

    sget-object p2, Ld0/h;->l:Lg/b;

    invoke-virtual {p2, v2, v0, v3}, Lg/b;->b(Ld0/h;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-static {v2}, Ld0/h;->b(Ld0/h;)V

    move p2, v1

    goto :goto_2

    :cond_4
    move p2, p1

    :goto_2
    if-eqz p2, :cond_5

    move p1, v1

    :cond_5
    if-eqz p1, :cond_6

    iput-object v0, p0, Ld0/i;->a:Ljava/lang/Object;

    iput-object v0, p0, Ld0/i;->b:Ld0/l;

    iput-object v0, p0, Ld0/i;->c:Ld0/m;

    :cond_6
    :goto_3
    return-void
.end method
