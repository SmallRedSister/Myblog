<!-- 文章打赏入口 -->
<div class ="post-donate">
    <div id="donate_board" class="donate_bar center">
        <a id="btn_donate" class="btn_donate" href="javascript:;" title="打赏"></a>
        <span class="donate_txt">
           ↑<br>
           喜欢文章就打赏一包辣条吧！
        </span>
        <br>
      </div>  
    <div id="donate_guide" class="donate_bar center donate-payment-list hidden">
        <figure class="donate-payment-item donate-gif-item">
            <img src="/images/pay/ic_wechat.gif" alt="微信打赏二维码">
            <figcaption>微信支付</figcaption>
        </figure>
    </div>
    <script type="text/javascript">
        document.getElementById('btn_donate').onclick = function(){
            $('#donate_board').addClass('hidden');
            $('#donate_guide').removeClass('hidden');
        }
    </script>
</div>
