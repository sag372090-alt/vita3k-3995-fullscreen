.class public final Lorg/vita3k/emulator/BarsHider;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final activity:Landroid/app/Activity;

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lorg/vita3k/emulator/BarsHider;->activity:Landroid/app/Activity;
    return-void
.end method

.method public static start(Landroid/app/Activity;)V
    .locals 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1e
    if-lt v0, v1, :end
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    new-instance v1, Lorg/vita3k/emulator/BarsHider;
    invoke-direct {v1, p0}, Lorg/vita3k/emulator/BarsHider;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :end
    return-void
.end method

.method public run()V
    .locals 5
    iget-object v0, p0, Lorg/vita3k/emulator/BarsHider;->activity:Landroid/app/Activity;
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z
    move-result v1
    if-nez v1, :end
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-virtual {v1}, Landroid/view/View;->hasWindowFocus()Z
    move-result v2
    if-eqz v2, :again
    invoke-virtual {v1}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;
    move-result-object v2
    if-eqz v2, :again
    const/4 v3, 0x2
    invoke-interface {v2, v3}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I
    move-result v3
    invoke-interface {v2, v3}, Landroid/view/WindowInsetsController;->hide(I)V
    :again
    const-wide/16 v3, 0x7d0
    invoke-virtual {v1, p0, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :end
    return-void
.end method
