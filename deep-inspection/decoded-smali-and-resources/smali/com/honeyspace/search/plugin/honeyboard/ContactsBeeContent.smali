.class public final Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent;
.super Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent$Companion;

.field private static final PROVIDER_AUTHORITY:Ljava/lang/String; = "com.samsung.android.app.galaxyfinder.honeyboard"


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent;->Companion:Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "primaryText"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "secondaryText"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent;->convertUri()V

    return-void
.end method

.method public constructor <init>(Lc9/h;)V
    .locals 3

    const-string v0, "content"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    iget-object v0, p1, Lc9/i0;->g:Landroid/net/Uri;

    .line 4
    iget-object v1, p1, Lc9/i0;->a:Ljava/lang/String;

    .line 5
    iget-object v2, p1, Lc9/h;->p:Ljava/lang/String;

    .line 6
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 7
    iget-object v2, p1, Lc9/h;->n:Ljava/lang/String;

    .line 8
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 9
    iget-object p1, p1, Lc9/h;->o:Ljava/lang/String;

    goto :goto_0

    .line 10
    :cond_0
    iget-object p1, p1, Lc9/h;->n:Ljava/lang/String;

    goto :goto_0

    .line 11
    :cond_1
    iget-object p1, p1, Lc9/h;->p:Ljava/lang/String;

    .line 12
    :goto_0
    invoke-direct {p0, v0, v1, p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final convertUri()V
    .locals 2

    const-string v0, "content://com.samsung.android.app.galaxyfinder.honeyboard"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->setUri(Landroid/net/Uri;)V

    return-void
.end method
