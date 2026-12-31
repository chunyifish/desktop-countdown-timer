Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName System.Drawing

[xml]$markup = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:shell="clr-namespace:System.Windows.Shell;assembly=PresentationFramework"
        Title="倒數計時器" Width="380" Height="290" MinWidth="288" MinHeight="234"
        WindowStartupLocation="CenterScreen" WindowStyle="None" Topmost="True"
        Background="Transparent" AllowsTransparency="True" FontFamily="Microsoft JhengHei UI"
        Foreground="#0F172A" UseLayoutRounding="True">
  <shell:WindowChrome.WindowChrome>
    <shell:WindowChrome CaptionHeight="0" ResizeBorderThickness="6" GlassFrameThickness="0" CornerRadius="0"/>
  </shell:WindowChrome.WindowChrome>
  <Window.Resources>
    <Style TargetType="Button">
      <Setter Property="Cursor" Value="Hand"/>
      <Setter Property="Background" Value="#F1F5F9"/>
      <Setter Property="BorderBrush" Value="Transparent"/>
      <Setter Property="Foreground" Value="#475569"/>
      <Setter Property="FontSize" Value="13"/>
      <Setter Property="FontWeight" Value="SemiBold"/>
      <Setter Property="Template">
        <Setter.Value>
          <ControlTemplate TargetType="Button">
            <Border Name="Face" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}"
                    BorderThickness="1" CornerRadius="8">
              <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
            </Border>
            <ControlTemplate.Triggers>
              <Trigger Property="IsMouseOver" Value="True">
                <Setter TargetName="Face" Property="Opacity" Value="0.76"/>
              </Trigger>
              <Trigger Property="IsPressed" Value="True">
                <Setter TargetName="Face" Property="Opacity" Value="0.55"/>
              </Trigger>
              <Trigger Property="IsEnabled" Value="False">
                <Setter TargetName="Face" Property="Opacity" Value="0.5"/>
              </Trigger>
            </ControlTemplate.Triggers>
          </ControlTemplate>
        </Setter.Value>
      </Setter>
    </Style>
  </Window.Resources>
  <Border Background="White" BorderThickness="1" BorderBrush="#D7DFEA" CornerRadius="13" Padding="15">
    <Grid>
      <Grid.RowDefinitions>
        <RowDefinition Height="28"/>
        <RowDefinition Height="*"/>
        <RowDefinition Height="14"/>
        <RowDefinition Height="0.25*"/>
        <RowDefinition Height="32"/>
        <RowDefinition Height="10"/>
        <RowDefinition Height="40"/>
      </Grid.RowDefinitions>
      <DockPanel>
        <Button Name="ExitButton" DockPanel.Dock="Right" Width="28" Background="Transparent" ToolTip="關閉">
          <Path Data="M0,0 L9,9 M0,9 L9,0" Stroke="#64748B" StrokeThickness="1.5"/>
        </Button>
        <Button Name="Minimize" DockPanel.Dock="Right" Width="28" Background="Transparent" ToolTip="最小化">
          <Path Data="M0,0 L10,0" Stroke="#64748B" StrokeThickness="1.5"/>
        </Button>
        <Button Name="Pin" DockPanel.Dock="Right" Width="62" Margin="0,0,4,0" ToolTip="切換置頂">
          <StackPanel Orientation="Horizontal">
            <Path Data="M0,1 L10,1 9,3 8,3 8,8 11,11 0,11 3,8 3,3 2,3 Z M5,11 L6,11 5.5,17 Z"
                  Fill="{Binding Foreground,RelativeSource={RelativeSource AncestorType=Button}}" RenderTransformOrigin="0.5,0.5" Margin="0,0,6,0">
              <Path.RenderTransform><RotateTransform Angle="45"/></Path.RenderTransform>
            </Path>
            <TextBlock Text="置頂" FontSize="12" VerticalAlignment="Center"/>
          </StackPanel>
        </Button>
        <StackPanel Name="DragArea" Background="Transparent" Orientation="Horizontal">
          <Path Stroke="#2563EB" StrokeThickness="1.6" VerticalAlignment="Center"
                Data="M6,1 H10 M8,1 V4 M8,7 V11 L11,13 M8,4 A7,7 0 1 0 8.01,4 Z"/>
          <TextBlock Text="倒數計時器" VerticalAlignment="Center" Margin="9,0,0,0" FontWeight="Bold" FontSize="13"/>
        </StackPanel>
      </DockPanel>
      <Button Grid.Row="1" Name="Display" Background="Transparent" Foreground="#0F172A" ToolTip="點一下設定時間">
        <Viewbox StretchDirection="Both" Margin="6,0">
          <TextBlock Name="Digits" FontFamily="Segoe UI" FontSize="64" FontWeight="Bold" Typography.NumeralAlignment="Tabular"/>
        </Viewbox>
      </Button>
      <Grid Grid.Row="2" Name="Track" Margin="6,0">
        <Border Background="#E2E8F0" Height="4" CornerRadius="2"/>
        <Grid Name="FillBar" HorizontalAlignment="Left">
          <Border Background="#2563EB" Height="4" CornerRadius="2"/>
          <Ellipse HorizontalAlignment="Right" Margin="0,0,-7,0" Height="14" Width="14" Fill="#2563EB" Stroke="White" StrokeThickness="2"/>
        </Grid>
      </Grid>
      <UniformGrid Name="Presets" Grid.Row="4" Rows="1" Margin="-4,0">
        <Button Tag="1" Content="1 分" Margin="4,0"/>
        <Button Tag="5" Content="5 分" Margin="4,0"/>
        <Button Tag="10" Content="10 分" Margin="4,0"/>
        <Button Tag="25" Content="25 分" Margin="4,0"/>
      </UniformGrid>
      <DockPanel Grid.Row="6">
        <Button Name="Plus" DockPanel.Dock="Right" Width="82" Content="+1 分鐘" BorderBrush="#E2E8F0" Margin="8,0,0,0"/>
        <Button Name="StartButton" Background="#2563EB" Foreground="White" FontSize="15" FontWeight="Bold">
          <StackPanel Orientation="Horizontal">
            <Path Name="Symbol" Fill="White" VerticalAlignment="Center" Margin="0,0,9,0"/>
            <TextBlock Name="ActionText"/>
          </StackPanel>
        </Button>
      </DockPanel>
      <Border Name="Editor" Grid.Row="1" Grid.RowSpan="6" Background="White" Visibility="Collapsed">
        <StackPanel VerticalAlignment="Center">
          <TextBlock Name="Hint" Text="設定時間（時:分:秒）" HorizontalAlignment="Center" FontSize="13"/>
          <TextBox Name="Entry" HorizontalContentAlignment="Center" FontFamily="Segoe UI" FontSize="30"
                   BorderBrush="#93C5FD" Foreground="#0F172A" MaxLength="8" Margin="0,8" Padding="3"/>
          <UniformGrid Rows="1" Height="34">
            <Button Name="Cancel" Content="取消" Margin="0,0,4,0"/>
            <Button Name="Confirm" Content="確定" Margin="4,0,0,0" Background="#2563EB" Foreground="White"/>
          </UniformGrid>
        </StackPanel>
      </Border>
    </Grid>
  </Border>
</Window>
'@
$form = [Windows.Markup.XamlReader]::Load([Xml.XmlNodeReader]::new($markup))
foreach ($node in $markup.SelectNodes('//*[@Name]')) {
    Set-Variable -Name $node.Name -Value $form.FindName($node.Name)
}

$script:running = $false
$script:remaining = [TimeSpan]::FromMinutes(5)
$script:duration = $script:remaining
$script:deadline = $null

function Update-Display {
    $seconds = [Math]::Ceiling($script:remaining.TotalSeconds)
    $minutes = [Math]::Floor(($seconds % 3600) / 60)
    $digits.Text = '{0:00}:{1:00}' -f $minutes, ($seconds % 60)
    if ($seconds -ge 3600) {
        $digits.Text = '{0:00}:{1}' -f [Math]::Floor($seconds / 3600), $digits.Text
    }
    $digits.Foreground = if ($seconds -eq 0) { '#DC2626' } else { '#0F172A' }
    $startButton.IsEnabled = $seconds -gt 0
    $plus.IsEnabled = $script:remaining.TotalSeconds -lt 359940
    $fraction = $script:remaining.TotalSeconds / [Math]::Max(1.0, $script:duration.TotalSeconds)
    $fillBar.Width = $track.ActualWidth * $fraction
}

function Set-Selected($button, $selected) {
    if ($selected) {
        $button.Background = '#EFF6FF'
        $button.Foreground = '#1D4ED8'
        $button.BorderBrush = '#BFDBFE'
    } else {
        $button.Background = '#F1F5F9'
        $button.Foreground = '#475569'
        $button.BorderBrush = 'Transparent'
    }
}

function Set-Remaining([TimeSpan]$value) {
    $script:duration = $value
    $script:remaining = $value
    if ($script:running) { $script:deadline = [DateTime]::UtcNow.Add($value) }
    foreach ($item in $presets.Children) {
        Set-Selected $item ($value.TotalMinutes -eq [int]$item.Tag)
    }
    Update-Display
}

function Set-Running([bool]$active) {
    $script:running = $active
    if ($active) {
        $script:deadline = [DateTime]::UtcNow.Add($script:remaining)
        $actionText.Text = '暫停'
        $symbol.Data = 'M0,0 H4 V12 H0 Z M7,0 H11 V12 H7 Z'
    } else {
        $script:deadline = $null
        $actionText.Text = '開始'
        $symbol.Data = 'M0,0 L10,6 L0,12 Z'
    }
}

function Update-Countdown {
    if (!$script:running) { return }
    $script:remaining = $script:deadline - [DateTime]::UtcNow
    if ($script:remaining -le [TimeSpan]::Zero) {
        $script:remaining = [TimeSpan]::Zero
        Set-Running $false
        [System.Media.SystemSounds]::Exclamation.Play()
    }
    Update-Display
}

$dragArea.Add_MouseLeftButtonDown({ $form.DragMove() })
$minimize.Add_Click({ $form.WindowState = 'Minimized' })
$exitButton.Add_Click({ $form.Close() })
$pin.Add_Click({
    $form.Topmost = !$form.Topmost
    Set-Selected $pin $form.Topmost
})
$track.Add_SizeChanged({ Update-Display })
foreach ($item in $presets.Children) {
    $item.Add_Click({
        param($sender, $eventArgs)
        Set-Running $false
        Set-Remaining ([TimeSpan]::FromMinutes([int]$sender.Tag))
    })
}
$startButton.Add_Click({
    Update-Countdown
    Set-Running (!$script:running -and $script:remaining.TotalSeconds -gt 0)
})
$plus.Add_Click({
    Update-Countdown
    Set-Remaining ($script:remaining.Add([TimeSpan]::FromMinutes(1)))
})

$display.Add_Click({
    Update-Countdown
    $script:wasRunning = $script:running
    Set-Running $false
    $hint.Text = '設定時間（時:分:秒）'
    $hint.Foreground = '#475569'
    $entry.Text = if ($digits.Text.Length -eq 5) { '00:' + $digits.Text } else { $digits.Text }
    $editor.Visibility = 'Visible'
    [void]$entry.Focus()
    $entry.SelectAll()
})
function Finish-Edit([bool]$save) {
    if ($save) {
        $value = $entry.Text.Trim()
        if ($value -notmatch '^([0-9]{1,2}):([0-5][0-9]):([0-5][0-9])$') {
            $hint.Text = '請輸入時:分:秒，例如 00:05:00'
            $hint.Foreground = '#DC2626'
            [void]$entry.Focus()
            return
        }
        Set-Remaining ([TimeSpan]::new([int]$Matches[1], [int]$Matches[2], [int]$Matches[3]))
    }
    $editor.Visibility = 'Collapsed'
    Set-Running ($script:wasRunning -and $script:remaining.TotalSeconds -gt 0)
    [void]$display.Focus()
}
$confirm.Add_Click({ Finish-Edit $true })
$cancel.Add_Click({ Finish-Edit $false })
$form.Add_PreviewKeyDown({
    param($sender, $keyEvent)
    if ($editor.IsVisible -and $keyEvent.Key -in @('Return','Escape')) {
        $keyEvent.Handled = $true
        Finish-Edit ($keyEvent.Key -eq 'Return')
    }
})

$timer = [Windows.Threading.DispatcherTimer]::new()
$timer.Interval = [TimeSpan]::FromMilliseconds(100)
$timer.Add_Tick({ Update-Countdown })
$form.Add_Closed({ $timer.Stop() })
Set-Selected $pin $form.Topmost
Set-Running $false
Set-Remaining $script:remaining
$timer.Start()
[void]$form.ShowDialog()
