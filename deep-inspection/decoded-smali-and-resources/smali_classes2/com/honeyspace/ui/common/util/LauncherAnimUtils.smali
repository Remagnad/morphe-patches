.class public final Lcom/honeyspace/ui/common/util/LauncherAnimUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final DRAWABLE_ALPHA:Landroid/util/IntProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/IntProperty<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/LauncherAnimUtils;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/LauncherAnimUtils;

    new-instance v0, Lcom/honeyspace/ui/common/util/LauncherAnimUtils$DRAWABLE_ALPHA$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/LauncherAnimUtils$DRAWABLE_ALPHA$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->DRAWABLE_ALPHA:Landroid/util/IntProperty;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getDRAWABLE_ALPHA()Landroid/util/IntProperty;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/IntProperty<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->DRAWABLE_ALPHA:Landroid/util/IntProperty;

    return-object p0
.end method
