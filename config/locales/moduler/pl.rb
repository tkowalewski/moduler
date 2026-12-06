{
  pl: {
    i18n: {
      plural: {
        keys: %i[one few many other],
        rule: lambda do |n|
          if n == 1 then :one
          elsif n.is_a?(Integer) && (2..4).cover?(n % 10) && !(12..14).cover?(n % 100) then :few
          elsif n.is_a?(Integer) then :many
          else :other
          end
        end
      }
    }
  }
}
