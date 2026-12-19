.class public final Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;
.super Lcom/honeyspace/search/plugin/honeyboard/BeeContent;
.source "SourceFile"


# instance fields
.field private final category:Ljava/lang/String;

.field private final icon:Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

.field private final mobileDeepLink:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "mobileDeepLink"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "category"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->icon:Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->mobileDeepLink:Ljava/lang/String;

    iput-object p5, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->category:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getCategory()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->category:Ljava/lang/String;

    return-object p0
.end method

.method public final getIcon()Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->icon:Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

    return-object p0
.end method

.method public final getMobileDeepLink()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->mobileDeepLink:Ljava/lang/String;

    return-object p0
.end method
