.class public final Lcom/honeyspace/ui/common/AnnounceResources;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/AnnounceResources$Companion;
    }
.end annotation


# static fields
.field public static final ANNOUNCE_DELAY_MEDIUM:J = 0x9c4L

.field public static final ANNOUNCE_DELAY_SHORT:J = 0x5dcL

.field public static final APPS_SCREEN:I = 0x1

.field public static final Companion:Lcom/honeyspace/ui/common/AnnounceResources$Companion;

.field public static final HOME_SCREEN:I


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/AnnounceResources$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/AnnounceResources$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/AnnounceResources;->Companion:Lcom/honeyspace/ui/common/AnnounceResources$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final getAddToFolder(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->add_to_folder:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.getString(R.string.add_to_folder)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(format, *args)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getCreateFolder(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->create_folder_with:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.getString(R.string.create_folder_with)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(format, *args)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getFolderCreated()Ljava/lang/String;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->folder_created:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getItemMoved()Ljava/lang/String;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->item_moved:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getMoveToEmptyCell(Landroid/graphics/Point;)Ljava/lang/String;
    .locals 5

    const-string v0, "cell"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->move_to_empty_cell:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.getString(R.string.move_to_empty_cell)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    iget v2, p1, Landroid/graphics/Point;->y:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    iget p1, p1, Landroid/graphics/Point;->x:I

    add-int/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(format, *args)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getMovedIntoFolder()Ljava/lang/String;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->added_to_folder:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getPageInfo(IIII)Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v1, Lcom/honeyspace/ui/common/R$string;->default_scroll_format:I

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v3, 0x1

    aput-object p2, v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, " "

    if-eqz p3, :cond_1

    if-eq p3, v3, :cond_0

    goto :goto_0

    :cond_0
    iget-object p3, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v1, Lcom/honeyspace/ui/common/R$string;->apps_screen_label:I

    invoke-virtual {p3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v0, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    iget-object p3, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v1, Lcom/honeyspace/ui/common/R$string;->home_screen_label:I

    invoke-virtual {p3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v0, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    sub-int/2addr p1, v3

    if-ne p4, p1, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget p1, Lcom/honeyspace/ui/common/R$string;->default_page:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, ", "

    invoke-static {p2, p1, p0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_2
    const-string p0, "pageInfo"

    invoke-static {p2, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p2
.end method

.method public final getRemovedFromHome(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "label"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/AnnounceResources;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$string;->item_removed_from_home:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.getString(R.string.item_removed_from_home)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format(format, *args)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
