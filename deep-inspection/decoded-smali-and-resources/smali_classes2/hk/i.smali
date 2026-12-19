.class public final Lhk/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Z

.field public static b:Lhk/i;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lhk/i;->a:Z

    const/4 v0, 0x0

    sput-object v0, Lhk/i;->b:Lhk/i;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lk9/c;->c0(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "edge_handle_setting_value"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    const/16 v0, 0x46

    if-nez p0, :cond_0

    invoke-static {p1}, Lwk/a;->d(Landroid/content/Context;)Lwk/g;

    move-result-object p0

    invoke-virtual {p0}, Lwk/g;->i()V

    const/4 p0, 0x1

    invoke-static {p1, p0}, Lk9/c;->G0(Landroid/content/Context;Z)V

    invoke-static {p1}, Lhk/i;->a(Landroid/content/Context;)V

    invoke-static {p1, v0}, Lk9/c;->K0(Landroid/content/Context;I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "edge_handle_size_percent"

    const/high16 v2, -0x40800000    # -1.0f

    invoke-static {p0, v1, v2}, Landroid/provider/Settings$Secure;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p0

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "edge_handler_position_percent"

    invoke-static {v1, v3, v2}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "edge_handle_transparency"

    const/4 v4, -0x1

    invoke-static {v2, v3, v4}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float p0, p0, v3

    if-gez p0, :cond_1

    sget-object p0, Lhk/q;->a:Lhk/v;

    new-instance v4, Lt2/e;

    const/4 v5, 0x2

    invoke-direct {v4, p1, v5}, Lt2/e;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, v4}, Lhk/v;->execute(Ljava/lang/Runnable;)V

    invoke-static {p1}, Lk9/c;->I(Landroid/content/Context;)F

    move-result p0

    invoke-static {p1, p0}, Lk9/c;->J0(Landroid/content/Context;F)V

    :cond_1
    cmpg-float p0, v1, v3

    if-gez p0, :cond_2

    invoke-static {p1}, Lk9/c;->J(Landroid/content/Context;)F

    move-result p0

    invoke-static {p1, p0}, Lk9/c;->I0(Landroid/content/Context;F)V

    :cond_2
    cmpg-float p0, v2, v3

    if-gez p0, :cond_3

    invoke-static {p1, v0}, Lk9/c;->K0(Landroid/content/Context;I)V

    :cond_3
    invoke-static {p1}, Lhk/i;->b(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 6

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "edge_handle_size"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-static {p0}, Lk9/c;->I(Landroid/content/Context;)F

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lk9/c;->K(Landroid/content/Context;)F

    move-result v1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lk9/c;->N(Landroid/content/Context;)F

    move-result v1

    :goto_0
    sget-object v3, Lhk/q;->a:Lhk/v;

    new-instance v4, Lhk/g;

    invoke-direct {v4, p0, v0, v1}, Lhk/g;-><init>(Landroid/content/Context;IF)V

    invoke-virtual {v3, v4}, Lhk/v;->execute(Ljava/lang/Runnable;)V

    invoke-static {p0, v1}, Lk9/c;->J0(Landroid/content/Context;F)V

    invoke-static {p0}, Lhk/i;->b(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "edge_handler_position"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const-string v3, "Edge.CocktailSettingHelper"

    if-ne v0, v2, :cond_2

    invoke-static {p0}, Lk9/c;->J(Landroid/content/Context;)F

    move-result v2

    goto :goto_1

    :cond_2
    const/high16 v2, 0x42c80000    # 100.0f

    sub-float/2addr v2, v1

    const/high16 v4, 0x40a00000    # 5.0f

    div-float/2addr v2, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "unitLength(%)="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v1, v4

    int-to-float v5, v0

    mul-float/2addr v5, v2

    add-float v2, v5, v4

    :goto_1
    invoke-static {p0, v2}, Lk9/c;->I0(Landroid/content/Context;F)V

    sget-boolean p0, Lhk/i;->a:Z

    if-eqz p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v4, "initSettingValues handleSize(%)="

    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " oldPositionIndex="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " handlePosition(%)="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .locals 5

    invoke-static {p0}, Lk9/c;->M(Landroid/content/Context;)F

    move-result v0

    invoke-static {p0}, Lk9/c;->N(Landroid/content/Context;)F

    move-result v1

    invoke-static {p0}, Lk9/c;->K(Landroid/content/Context;)F

    move-result v2

    sget-object v3, Lhk/q;->a:Lhk/v;

    new-instance v4, Lhk/h;

    invoke-direct {v4, p0, v0, v1, v2}, Lhk/h;-><init>(Landroid/content/Context;FFF)V

    invoke-virtual {v3, v4}, Lhk/v;->execute(Ljava/lang/Runnable;)V

    cmpg-float v3, v0, v1

    if-gez v3, :cond_0

    invoke-static {p0, v1}, Lk9/c;->J0(Landroid/content/Context;F)V

    goto :goto_0

    :cond_0
    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    invoke-static {p0, v2}, Lk9/c;->J0(Landroid/content/Context;F)V

    :cond_1
    :goto_0
    return-void
.end method
