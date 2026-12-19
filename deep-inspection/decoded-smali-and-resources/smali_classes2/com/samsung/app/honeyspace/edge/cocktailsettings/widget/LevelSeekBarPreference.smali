.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/LevelSeekBarPreference;
.super Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 4
    invoke-direct {p0, p1, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/LevelSeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 3
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/LevelSeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/LevelSeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method public final u(Ls2/c0;)V
    .locals 0

    invoke-super {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->u(Ls2/c0;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->j0:Landroidx/appcompat/widget/SeslSeekBar;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/j3;->setMode(I)V

    return-void
.end method
