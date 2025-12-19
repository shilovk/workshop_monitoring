class HelloController < ApplicationController
  def index
    if perf_test_request?
      # тут эмулируем тормоза
      sleep 2
    else
      # go_to_payment_gateway
    end

    Yabeda.top_shop.index_page_opened.increment
    render plain: "Главная страница"
  end

  def refresh_online
    users_online_count = rand(100..1000)
    Yabeda.top_shop.user_online.set({}, users_online_count)
    render plain: "#{users_online_count} users online now"
  end

  def seed_everything
    GenerateEverythingJob.perform_now
    render plain: "Done!"
  end

  private

  def perf_test_request?
    # пример: из k6 заголовок X-Perf-Test: 1
    request.headers["X-Perf-Test"] == "1"
    # или так, если нужны все варианты написания:
    # request.headers['HTTP_X_PERF_TEST'] == '1'
  end
end
