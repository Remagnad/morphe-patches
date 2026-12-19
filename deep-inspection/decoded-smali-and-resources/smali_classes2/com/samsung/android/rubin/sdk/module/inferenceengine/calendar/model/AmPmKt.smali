.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/calendar/model/AmPmKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final toSdkAmPm(Lrg/b;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/calendar/model/AmPm;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/calendar/model/AmPm;->ND:Lcom/samsung/android/rubin/sdk/module/inferenceengine/calendar/model/AmPm;

    :try_start_0
    invoke-static {p0}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/calendar/model/AmPm;->valueOf(Ljava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/calendar/model/AmPm;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method
