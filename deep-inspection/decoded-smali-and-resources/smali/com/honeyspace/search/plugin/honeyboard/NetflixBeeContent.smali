.class public final Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;
.super Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent$Companion;

.field private static final PROVIDER_AUTHORITY:Ljava/lang/String; = "com.samsung.android.app.galaxyfinder.honeyboard"


# instance fields
.field private iconUri:Landroid/net/Uri;

.field private final link:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->Companion:Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 2

    const-string v0, "link"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconUri"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const-string v1, ""

    invoke-direct {p0, v0, p1, v1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->link:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->iconUri:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->convertUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->setUri(Landroid/net/Uri;)V

    return-void
.end method

.method private final convertUri()Landroid/net/Uri;
    .locals 1

    const-string v0, "content://com.samsung.android.app.galaxyfinder.honeyboard"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->iconUri:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getLink()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->link:Ljava/lang/String;

    return-object p0
.end method
